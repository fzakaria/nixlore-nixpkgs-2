From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Thu, 08 Dec 2022 06:36:18 +0000
Message-ID: <197418.c1342141729@nixpkgs.nixlore.dev>
In-Reply-To: <197418@nixpkgs.nixlore.dev>
References: <197418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197418#issuecomment-1342141729
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still the same problem.
```
---------------------------------------------
                launching...
  _  _____  ____                _
 | |/ / _ \|  _ \ ___  __ _  __| | ___ _ __
 | ' / | | | |_) / _ \/ _` |/ _` |/ _ \ '__|
 | . \ |_| |  _ <  __/ (_| | (_| |  __/ |
 |_|\_\___/|_| \_\___|\__,_|\__,_|\___|_|

 It's a scroll... It's a codex... It's KOReader!

 [*] Current time: 12/08/22-14:35:01
 [*] Version: v2022.11

ffi.load: libs/libutf8proc.so.2
ffi.load: blitbuffer
ffi.load: SDL2
ffi.load: SDL2
Starting SDL in /nix/store/vgzirkqyb53h7hv989pbgdz4xffhgw7g-luajit-2.1.0-2022-10-04/bin/
ffi.load: libs/liblodepng.so
12/08/22-14:35:02 INFO  initializing for device Linux 
12/08/22-14:35:02 INFO  framebuffer resolution: {
  h = 800,
  w = 600
} --[[table: 0x7fc542d43880]] 
ffi.load: libs/libmupdf.so
ffi.load: libs/libwrap-mupdf.so
12/08/22-14:35:02 INFO  Performing one-time migration for 20191129 
12/08/22-14:35:02 INFO  Performing one-time migration for 20200421 
ffi.load: libs/libfreetype.so.6
ffi.load: libs/libharfbuzz.so.0
ffi.load: libs/libzstd.so.1
12/08/22-14:35:02 INFO  /home/e/.config/koreader/cache/fontlist/fontinfo.dat fopen: No such file or directory -> initializing it 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210306 (1/2) 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210306 (2/2) 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210330 
ffi.load: sqlite3
12/08/22-14:35:02 INFO  Performing one-time migration for 20210404 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210409 
12/08/22-14:35:02 WARN  os.rename: /home/e/.config/koreader/cache/fontinfo.dat: No such file or directory 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210412 
12/08/22-14:35:02 WARN  os.rename: /home/e/.config/koreader/cache/calibre-libraries.lua: No such file or directory 
12/08/22-14:35:02 WARN  os.rename: /home/e/.config/koreader/cache/calibre-books.dat: No such file or directory 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210414 
12/08/22-14:35:02 WARN  os.remove: /home/e/.config/koreader/cache/calibre/books.dat: No such file or directory 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210503 & 20210508 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210622 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210521 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210531 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210629 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210715 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210720 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210831 
12/08/22-14:35:02 INFO  Performing one-time migration for 20210925 
12/08/22-14:35:02 INFO  Performing one-time migration for 20220116 
12/08/22-14:35:02 INFO  Performing one-time migration for 20220205 
12/08/22-14:35:02 INFO  Performing one-time migration for 20220819 
12/08/22-14:35:02 INFO  Performing one-time migration for 20220914 
12/08/22-14:35:02 INFO  Performing one-time migration for 20220930 
12/08/22-14:35:02 WARN  loadfile: cannot open /home/e/.config/koreader/defaults.persistent.lua: No such file or directory 
12/08/22-14:35:02 WARN  os.rename: /home/e/.config/koreader/defaults.persistent.lua: No such file or directory 
12/08/22-14:35:02 INFO  Performing one-time migration for 20221027 
/nix/store/vgzirkqyb53h7hv989pbgdz4xffhgw7g-luajit-2.1.0-2022-10-04/bin/luajit: frontend/ui/event.lua:33: attempt to call field 'pack' (a nil value)
stack traceback:
	frontend/ui/event.lua:33: in function 'new'
	frontend/ui/uimanager.lua:159: in function 'show'
	./reader.lua:226: in main chunk
	[C]: at 0x00406300
```
