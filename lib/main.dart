// Importamos el paquete principal de Flutter (Material Design)
import 'package:flutter/material.dart';

// La función main() es el punto de entrada de la app
void main() {
  // runApp() infla el widget principal y lo muestra en pantalla
  runApp(const MiAppPrincipal());
}

// Este es el widget "raíz" de tu aplicación
class MiAppPrincipal extends StatelessWidget {
  const MiAppPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Quitamos la cinta de "DEBUG"
      debugShowCheckedModeBanner: false,
      // 'home' es la primera pantalla que se verá
      home: PantallaWidgets(),
    );
  }
}

// --- AQUÍ ES DONDE VAMOS A TRABAJAR ---
// Esta es la pantalla donde configuraremos los 5 widgets
class PantallaWidgets extends StatelessWidget {
  const PantallaWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold es el "lienzo" básico de una pantalla (fondo blanco, etc.)
    return Scaffold(
      // AppBar es la barra azul de arriba
      appBar: AppBar(
        title: Text('Mi Tarea de Widgets'),
        backgroundColor: Colors.blueAccent,
      ),
      // 'body' es el contenido principal de la pantalla
      body: Padding(
        // Añadimos un Padding general para que no esté pegado a los bordes
        padding: const EdgeInsets.all(16.0),
        child: Column(
          // WIDGET 1: COLUMN (Organiza verticalmente)
          crossAxisAlignment:
              CrossAxisAlignment.start, // Alinea hijos a la izquierda
          children: [
            // WIDGET 2: TEXT
            Text(
              '¡Hola, este es un Título!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            // Un espacio
            SizedBox(height: 20),

            // WIDGET 3: CONTAINER (Una caja decorada)
            Container(
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.grey[200], // Fondo gris claro
                borderRadius: BorderRadius.circular(10), // Esquinas redondeadas
              ),
              child: Text(
                'Esto es un texto dentro de un Container. El Container me da fondo y espaciado.',
              ),
            ),

            // Otro espacio
            SizedBox(height: 20),

            // WIDGET 4: ROW (Organiza horizontalmente)
            Text('Esto es un Row:'),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround, // Espacia a los hijos
              children: [
                // Usamos Text y Container otra vez
                Container(
                  color: Colors.red,
                  padding: EdgeInsets.all(8),
                  child: Text('Hijo 1'),
                ),
                Container(
                  color: Colors.green,
                  padding: EdgeInsets.all(8),
                  child: Text('Hijo 2'),
                ),
                Container(
                  color: Colors.blue,
                  padding: EdgeInsets.all(8),
                  child: Text('Hijo 3'),
                ),
              ],
            ),

            // Otro espacio
            SizedBox(height: 20),

            // WIDGET 5: STACK (Apila widgets uno encima de otro)
            Text('Esto es un Stack:'),
            Stack(
              alignment: Alignment.center, // Centra los hijos apilados
              children: [
                // Elemento del fondo
                Container(width: 200, height: 200, color: Colors.deepPurple),
                // Elemento de en medio
                Container(width: 100, height: 100, color: Colors.amber),
                // Elemento de encima
                Text(
                  '¡Estoy encima!',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
