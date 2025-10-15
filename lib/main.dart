import 'package:flutter/material.dart';

void main()
=> runApp(MyApp());

class MyApp extends StatelessWidget {
 final List<Map<String, String>> songs = [
    {'title': 'Shape of You', 'artist': 'Ed Sheeran'},
    {'title': 'Blinding Lights', 'artist': 'The Weeknd'},
    {'title': 'Levitating', 'artist': 'Dua Lipa'},
    {'title': 'Uptown Funk', 'artist': 'Bruno Mars'},
    
  ];

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Music Playlist App',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Music Playlist'),
        ),
        body: ListView.builder(
          itemCount: songs.length,
          itemBuilder: (context, index) {
            final song = songs[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: ListTile(
                leading: Icon(Icons.music_note),
                title: Text(song['title'] ?? ''),
                subtitle: Text(song['artist'] ?? ''),
                onTap: () {
                  final snackBar = SnackBar(
                    content: Text(
                      'You selected ${song['title']} by ${song['artist']}.',
                    ),
                    duration: Duration(seconds: 1),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                },
                trailing: ElevatedButton(
                  child: Text('Play'),
                  onPressed: () {
                    final snackBar = SnackBar(
                      content: Text('Now playing ${song['title']}!'),
                      duration: Duration(seconds: 1),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  },
                ),
              ),
            );
          }
        )
      )
    );
  }
}