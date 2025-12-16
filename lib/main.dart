import 'package:flutter/material.dart';
void main() {
  runApp(FoodOrderingApp());
}
class FoodItem {
  final String name;
  final double price;
  final String image;

  FoodItem({required this.name, required this.price, required this.image,});
}
List<FoodItem> cart = [];
class FoodOrderingApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Ordering App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RestaurantListPage(),
    );
  }
}
class RestaurantListPage extends StatelessWidget {
  RestaurantListPage({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> restaurants = [
    {'name': 'بنز', 'image': 'images/new.jpg', 'deliveryPrice': 3.0, 'rating': 4.5, 'location': 'الجانب الايسر حي الضباط '},
    {'name': 'لفي', 'image': 'images/lafe_extream.jpg', 'deliveryPrice': 3.0, 'rating': 4.0, 'location': 'الجانب الايسر سائدين الامام الاعظم'},
    {'name': 'قصر السلطان', 'image': 'images/qaser_cover.jpg', 'deliveryPrice': 3.0, 'rating': 5.0, 'location': 'الجانب الايسر حي المصارف'},
    {'name': 'بيتزا يمي', 'image': 'images/pizza_cover.jpg', 'deliveryPrice': 2.0, 'rating': 3.5, 'location': 'الجانب الايسر حي النور'},
    {'name': 'واو', 'image': 'images/burger_wow.jpg', 'deliveryPrice': 2.5, 'rating': 3.0, 'location': 'الجانب الايسر حي الاندلس'},
    {'name': 'خطار', 'image': 'images/k_arais.jpg', 'deliveryPrice': 3.0, 'rating': 4.0, 'location': 'الجانب الايسر حي الضباط'},
    {'name': 'السور', 'image': 'images/alsoor_kozy.jpg', 'deliveryPrice': 3.0, 'rating': 4.5, 'location': 'الجانب الايسر حي المهندسين'},
    {'name': 'فايكنك بركر', 'image': 'images/v_super.jpg', 'deliveryPrice': 4.5, 'rating': 5.0, 'location': 'الجانب الايسر حي الضباط'},
    {'name': 'كاف كافيه', 'image': 'images/kaf_fata.jpg', 'deliveryPrice': 2.5, 'rating': 4.0, 'location': 'الجانب الايسر حي السكر'},
    {'name': 'كودو كودو', 'image': 'images/kudo_zinger.jpg', 'deliveryPrice': 2.0, 'rating': 3.5, 'location': 'الجانب الايسر حي الضباط'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.search,
            color: Color.fromARGB(255, 255, 17, 0),
          ),
          onPressed: () {
          },
        ),
        title: TextField(
          decoration: InputDecoration(
            hintText: 'Search...',
            hintStyle: TextStyle(color: const Color.fromARGB(255, 255, 0, 0)),
            border: InputBorder.none,
          ),
          style: const TextStyle(color: Color.fromARGB(255, 255, 0, 0)),
          onChanged: (value) {
            
          },
        ),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: restaurants.length,
          itemBuilder: (context, index) {
            final restaurant = restaurants[index];
            final image = restaurant['image'] ?? 'assets/images/default.jpg';
            final name = restaurant['name'] ?? 'Unknown';
            final deliveryPrice = restaurant['deliveryPrice'] ?? 0.0;
            final rating = restaurant['rating'] ?? 0.0;
            final location = restaurant['location'] ?? 'Unknown location';

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MenuPage(
                      restaurantName: name,
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(
                      color: Color.fromARGB(255, 255, 2, 2),
                      width: 2,
                    ),
                  ),
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                            child: Image.asset(
                              image,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Row(
                              children: List.generate(5, (i) {
                                return Icon(
                                  i < rating ? Icons.star : Icons.star_border,
                                  color: Colors.white,
                                  size: 16,
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '  ${deliveryPrice.toStringAsFixed(2)} IQD : سعر التوصيل',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Color.fromARGB(255, 77, 77, 77),
                                  ),
                                ),
                                Text(
                                  ' الموقع : $location  ',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color.fromARGB(255, 78, 78, 78),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                                color: Color.fromARGB(255, 55, 55, 55),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: const Footer(currentIndex: 0),
    );
  }
}

class MenuPage extends StatelessWidget {
  final String restaurantName;

  MenuPage({required this.restaurantName});

  final Map<String, List<FoodItem>> restaurantMenus = {
    'بنز': [
      FoodItem(name: 'كلاسك بركر', price: 5.0, image: 'images/clasic_burger.jpg'),
      FoodItem(name: 'تشيز بركر', price: 6.0, image: 'images/cheese_burger.jpg'),
      FoodItem(name: 'زنجر', price: 5.0, image: 'images/zenger_bunz.jpg'),
      FoodItem(name: 'سلطة سيزر', price: 4.0, image: 'images/cesser.jpg'),
      FoodItem(name: 'بيتزا ماراجاريتا', price: 8.0, image: 'images/bunz_pizza.jpg'),
    ],
    'لفي': [
      FoodItem(name: 'كومبير لفي', price: 5.0, image: 'images/lafe_comber.jpg'),
      FoodItem(name: 'اكستريم بركر', price: 3.5, image: 'images/lafe_extream.jpg'),
      FoodItem(name: 'مكسيكان بركر', price: 5.5, image: 'images/lafe_maxican.jpg'),
      FoodItem(name: 'كوينز بركر', price: 4.5, image: 'images/lafe_quinz.jpg'),
      FoodItem(name: 'ورق عنب', price: 4.5, image: 'images/lafe_we.jpg'),
    ],
'قصر السلطان': [
      FoodItem(name: 'كباب هندي', price: 10.0, image: 'images/qaser_kabab.jpg'),
      FoodItem(name: 'بيف تشيز ستيك', price: 4.0, image: 'images/qaser_beef.jpg'),
      FoodItem(name: 'دجاج بالكاري', price: 4.0, image: 'images/qaser_chicken.jpg'),
      FoodItem(name: 'ستيك قصر السلطان', price: 12.0, image: 'images/qaser_steek.jpg'),
      FoodItem(name: 'كبة مقلية', price: 7.0, image: 'images/qaser_koba.jpg'),

    ],
    'بيتزا يمي': [
      FoodItem(name: 'بيتزا ماراجاريتا', price: 12.0, image: 'images/py_cheese.jpg'),
      FoodItem(name: 'بيتزا دجاج', price: 8.0, image: 'images/py_chicken.jpg'),
      FoodItem(name: 'بيتزا ببروني', price: 8.0, image: 'images/py_pepperoni.jpg'),
      FoodItem(name: 'بيتزا خضراوات', price: 8.0, image: 'images/py_vegetables.jpg'),
    ],
    'واو': [
      FoodItem(name: 'بركر واو', price: 6.5, image: 'images/burger_wow.jpg'),
      FoodItem(name: 'سلطة فتوش', price: 5.0, image: 'images/ftoosh_wow.jpg'),
      FoodItem(name: 'ريزو دجاج مقرمش', price: 5.0, image: 'images/rizzo_wow.jpg'),
      FoodItem(name: 'صاج لحم', price: 5.0, image: 'images/saj_wow.jpg'),
    ],
    'خطار': [
      FoodItem(name: 'عرايس', price: 5.0, image: 'images/k_arais.jpg'),
      FoodItem(name: 'وجبة كرسبي', price: 6.0, image: 'images/k_crspy.jpg'),
      FoodItem(name: 'بيتزا لحم', price: 6.0, image: 'images/k_pizza.jpg'),
      FoodItem(name: 'ريزو', price: 6.0, image: 'images/k_rizzo.jpg'),

    ],
    'السور': [
      FoodItem(name: 'فاهيتا', price: 4.0, image: 'images/alsoor_faheta.jpg'),
      FoodItem(name: 'قوزي', price: 15.0, image: 'images/alsoor_kozy.jpg'),
      FoodItem(name: 'بيتزا لحم', price: 10.0, image: 'images/alsoor_pizza.jpg'),
      FoodItem(name: 'صاج ايطالي', price: 5.0, image: 'images/alsoor_saj.jpg'),

    ],
    'فايكنك بركر': [
      FoodItem(name: 'كلاسيك بركر', price: 5.0, image: 'images/v_classic.jpg'),
      FoodItem(name: 'فاهيتا لحم', price: 4.5, image: 'images/v_faheta.jpg'),
      FoodItem(name: 'سوبر جيز بركر', price: 6.5, image: 'images/v_super.jpg'),
      FoodItem(name: 'فلوكي فرايز', price: 4.5, image: 'images/v_vlogy.jpg'),
    ],
    'كاف كافيه': [
      FoodItem(name: 'فته لحم', price: 5.0, image: 'images/kaf_fata.jpg'),
      FoodItem(name: 'كفتة لحم', price: 4.5, image: 'images/kaf_kfta.jpg'),
      FoodItem(name: 'كبة مصلاوية', price: 3.5, image: 'images/kaf_koba.jpg'),
      FoodItem(name: 'معكرونة باللحم', price: 5.5, image: 'images/kaf_pasta.jpg'),
      FoodItem(name: 'سلطة جرجير', price: 3.5, image: 'images/kaf_salad.jpg'),
    ],
    'كودو كودو': [
      FoodItem(name: 'كريسبي رول', price: 5.0, image: 'images/kudo_cespyroll.jpg'),
      FoodItem(name: 'تشكن لودر', price: 3.5, image: 'images/kudo_loder.jpg'),
      FoodItem(name: 'زنجر', price: 3.5, image: 'images/kudo_zinger.jpg'),
    ]
  };

  @override
  Widget build(BuildContext context) {
    final menuItems = restaurantMenus[restaurantName] ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          '$restaurantName',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          FoodDetailPage(foodItem: menuItems[index]),
                    ),
                  );
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(
                      color: Colors.red,
                      width: 2,
                    ),
                  ),
                  elevation: 4,
                  child: Row(
                    children: [
                      
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            menuItems[index].image,
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                     
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  menuItems[index].name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  '${menuItems[index].price.toStringAsFixed(2)} IQD',
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    bottomNavigationBar: const Footer(currentIndex: 0));
  }
}

class FoodDetailPage extends StatefulWidget {
  final FoodItem foodItem;

  FoodDetailPage({required this.foodItem});

  @override
  _FoodDetailPageState createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:const Color.fromARGB(255, 255, 255, 255) ,
        title: Text(widget.foodItem.name,
        style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),),
      ),
      body: Container(
        color: const Color.fromARGB(255, 255, 255, 255), 
        height: double.infinity, 
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  widget.foodItem.image,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 20),
              Text(
                widget.foodItem.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              
              Text('${widget.foodItem.price.toStringAsFixed(2)} IQD'),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.remove),
                    onPressed: () {
                      setState(() {
                        if (quantity > 1) quantity--;
                      });
                    },
                  ),
                  Text(quantity.toString()),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () {
                      setState(() {
                        quantity++;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 0, 0), 
                foregroundColor: const Color.fromARGB(255, 255, 149, 149),
                      ),
                onPressed: () {
                  for (int i = 0; i < quantity; i++) {
                    cart.add(widget.foodItem);
                  }
                  Navigator.pop(context);
                },
                child: Text('(${(widget.foodItem.price * quantity).toStringAsFixed(2)} IQD) أضف الى السلة',style: TextStyle(color: Colors.white),),
              ),
            ],
          ),
        ),
      ),
    bottomNavigationBar: const Footer(currentIndex: 0));
  }
}
class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}
class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    double totalPrice = cart.fold(0.0, (sum, item) => sum + item.price);
    return Scaffold(
      appBar: AppBar(
        title: Text('السلة'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: const Color.fromARGB(255, 47, 47, 47)),
          onPressed: () => Navigator.pop(context), 
        ),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
      ),
      body: Container(
        color: const Color.fromARGB(255, 255, 255, 255),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      margin: EdgeInsets.symmetric(vertical: 8.0),
                      elevation: 5,
                      child: ListTile(
                        leading: Image.asset(
                          cart[index].image, 
                          width: 50, 
                          height: 50, 
                          fit: BoxFit.cover
                        ),  // Display the food item's image
                        title: Text(
                          cart[index].name,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        subtitle: Text('${cart[index].price.toStringAsFixed(2)} IQD'),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeItemFromCart(index),
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255), 
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color.fromARGB(255, 255, 0, 0),
                    width: 2.0,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Price:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('${totalPrice.toStringAsFixed(2)} IQD', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _checkout(),
                child: Text('متابعة الدفع', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color:
                 const Color.fromARGB(255, 255, 255, 255))),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 25.0),
                  backgroundColor: const Color.fromARGB(255, 255, 0, 0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const Footer(currentIndex: 1),
    );
  }
  void _removeItemFromCart(int index) {
    setState(() {
      cart.removeAt(index);
    });
  }
  void _checkout() {
    Navigator.pushNamed(context, '/checkout');
  }
}
class Footer extends StatelessWidget {
  final int currentIndex;
  const Footer({Key? key, required this.currentIndex}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      currentIndex: currentIndex,
      selectedItemColor: const Color.fromARGB(255, 255, 0, 0),
      unselectedItemColor: const Color.fromARGB(255, 255, 0, 0),
      selectedLabelStyle: const TextStyle(color: Colors.white), 
      unselectedLabelStyle: const TextStyle(color: Colors.white), 
      onTap: (index) {
        if (index == 0) {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>  RestaurantListPage()));
        } else if (index == 1) {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) =>  CartPage()));
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home,color: Color.fromARGB(255, 255, 0, 0),),
          label: 'الرئيسية',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart,color: Color.fromARGB(255, 255, 0, 0),),
          label: 'السلة' ,
        ),
      ],
    );
  }
}
