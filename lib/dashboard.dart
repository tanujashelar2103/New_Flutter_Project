import 'package:flutter/material.dart';
import 'package:my_new_project/dashboard.dart';


class DashboardPage extends StatefulWidget{
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
  }

class _DashboardPageState extends State<DashboardPage> {
  bool agreeTerms = false;
  bool anonymous = false;
  String? prasadType = "Sweet";
  String? selectedTemple = "Temples";
  double amount = 100;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard"),backgroundColor: Colors.deepPurple),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("FloatingActionButton pressed")),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Ganpati Bappa Morya 🙏",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("ElevatedButton pressed")),
                );
              },
              child: const Text("ElevatedButton"),
            ),
            TextButton(onPressed: () {}, child: const Text("TextButton")),
            OutlinedButton(onPressed: () {}, child: const Text("OutlinedButton")),
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),

            const SizedBox(height: 20),
            CheckboxListTile(
              title: const Text("I agree to bring fruits"),
              value: agreeTerms,
              onChanged: (val) => setState(() => agreeTerms = val!),
            ),
            SwitchListTile(
              title: const Text("Donate anonymously"),
              value: anonymous,
              onChanged: (val) => setState(() => anonymous = val),
            ),
            RadioListTile(
              title: const Text("Sweet"),
              value: "Sweet",
              groupValue: prasadType,
              onChanged: (val) => setState(() => prasadType = val),
            ),
            RadioListTile(
              title: const Text("Savory"),
              value: "Savory",
              groupValue: prasadType,
              onChanged: (val) => setState(() => prasadType = val),
            ),

            const SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedTemple,
                  isExpanded: true,
                  items:[
                    DropdownMenuItem(
                      value:"Temples",
                      child:Row(
                        children: [
                         Image.asset("assets/images/main.png",width:24,height:24),
                          const SizedBox(width:8),
                          const Text("Temples"),
                        ],
                      ),
                    ),
                    DropdownMenuItem(
                      value: "Dagusheth",
                      child: Row(
                        children:  [
                          Image.asset("assets/images/dagdushet.png",width:24,height:24),
                         // Icon(Icons.star, color: Colors.orange),
                          SizedBox(width: 8),
                          Text("Dagusheth"),
                        ],
                      ),
                    ),
                    DropdownMenuItem(
                      value: "Tulsi Bhaug Ganpati",
                      child: Row(
                        children: [
                          Image.asset("assets/images/tulsibhaug.png",width:24,height:24),
                          //Icon(Icons.local_florist, color: Colors.green),
                          SizedBox(width: 8),
                          Text("Tulsi Bhaug Ganpati"),
                        ],
                      ),
                    ),
                    DropdownMenuItem(
                      value: "Kasba Ganpati",
                      child: Row(
                        children: [
                          Image.asset("assets/images/kasba.png",width:24,height:24),
                          //Icon(Icons.location_city, color: Colors.blue),
                          SizedBox(width: 8),
                          Text("Kasba Ganpati"),
                        ],
                      ),
                    ),
                    DropdownMenuItem(
                      value: "Talim Ganpati",
                      child: Row(
                        children: [
                          Image.asset("assets/images/talim.png",width:24,height:24),
                        //  Icon(Icons.sports_kabaddi, color: Colors.red),
                          SizedBox(width: 8),
                          Text("Talim Ganpati"),
                        ],
                      ),
                    ),
                  ],
              onChanged: (val) {
                if (val != null) {
                setState(() => selectedTemple = val);
                  }
                },
            ),

            const SizedBox(height: 20),
            Slider(
              value: amount,
              min: 50,
              max: 500,
              divisions: 9,
              label: "₹${amount.round()}",
              onChanged: (val) => setState(() => amount = val),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2030),
                );
                if (date != null) setState(() => selectedDate = date);
              },
              child: const Text("Select Date"),
            ),
            if (selectedDate != null)
              Text("Selected Date: ${selectedDate!.toLocal()}".split(' ')[0]),
            ElevatedButton(
              onPressed: () async {
                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (time != null) setState(() => selectedTime = time);
              },
              child: const Text("Select Time"),
            ),
            if (selectedTime != null)
              Text("Selected Time: ${selectedTime!.format(context)}"),

            const SizedBox(height: 20),
            InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Submit")),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                color: Colors.amber,
                child: const Text("Successfully submited "),
              ),
            ),

            const SizedBox(height: 10),
            GestureDetector(
              onDoubleTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Double tapped!")),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                color: Colors.lightBlue,
                child: const Text("Double Tap here (GestureDetector)"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}