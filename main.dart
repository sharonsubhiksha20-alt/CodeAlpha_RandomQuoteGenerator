import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Premium Quotes',
      theme: ThemeData(
        useMaterial3: true,
        // Using built-in premium serif stylings for that high-end look
        typography: Typography.material2021(),
      ),
      home: const QuoteScreen(),
    );
  }
}

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final List<Map<String, String>> _quotes = [
    {
      "text": "The only way to do great work is to love what you do.",
      "author": "Steve Jobs"
    },
    {
      "text": "In the middle of every difficulty lies opportunity.",
      "author": "Albert Einstein"
    },
    {
      "text": "Get busy living or get busy dying.",
      "author": "Stephen King"
    },
    {
      "text": "The mind is everything. What you think you become.",
      "author": "Buddha"
    },
    {
      "text": "Yesterday is history, tomorrow is a mystery, but today is a gift. That is why it is called the present.",
      "author": "Master Oogway"
    },
    {
      "text": "It always seems impossible until it's done.",
      "author": "Nelson Mandela"
    }
  ];

  late Map<String, String> _currentQuote;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _changeQuote();
  }

  void _changeQuote() {
    setState(() {
      _currentQuote = _quotes[_random.nextInt(_quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Premium Deep Dark Forest Green Background
      backgroundColor: const Color(0xFF0B1B14), 
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // Smooth transition for changing quotes
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Container(
                  key: ValueKey<String>(_currentQuote["text"]!),
                  padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 24.0),
                  decoration: BoxDecoration(
                    // Translucent card overlay to blend with the forest green
                    color: const Color(0xFF142920).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(32.0),
                    border: Border.all(
                      color: const Color(0xFFD4AF37).withOpacity(0.15), // Subtle Gold Border
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Elegant Gold Quote Mark Accent
                      Text(
                        "“",
                        style: TextStyle(
                          fontSize: 70,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFD4AF37).withOpacity(0.3), // Muted Gold
                          height: 0.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      
                      // Unique Serif Quote Text - Highly Visible
                      Text(
                        _currentQuote["text"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Georgia', // Elegant, unique serif font styling
                          fontSize: 22.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFF4F7F5), // Crisp off-white text
                          height: 1.6,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 24.0),
                      
                      // Clean Subtext for Author
                      Text(
                        "—  ${_currentQuote["author"]!}",
                        style: const TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1.5,
                          color: Color(0xFFD4AF37), // Luxury Gold Text Accent
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Premium Contrast Button
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD4AF37).withOpacity(0.1),
                      blurRadius: 20,
                      spreadRadius: 2,
                    )
                  ]
                ),
                child: ElevatedButton(
                  onPressed: _changeQuote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4AF37), // Royal Gold Accent
                    foregroundColor: const Color(0xFF0B1B14), // Dark Forest Text
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48.0, 
                      vertical: 18.0
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100.0),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'NEW QUOTE',
                    style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2.0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40.0),
            ],
          ),
        ),
      ),
    );
  }
}