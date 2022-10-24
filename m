From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Mon, 24 Oct 2022 01:53:45 +0000
Message-ID: <197418.r1152440641@nixpkgs.nixlore.dev>
In-Reply-To: <197418@nixpkgs.nixlore.dev>
References: <197418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197418#pullrequestreview-1152440641
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashed on my machine, did investigate into it further.
```
./results/koreader/bin/koreader
---------------------------------------------
                launching...
  _  _____  ____                _
 | |/ / _ \|  _ \ ___  __ _  __| | ___ _ __
 | ' / | | | |_) / _ \/ _` |/ _` |/ _ \ '__|
 | . \ |_| |  _ <  __/ (_| | (_| |  __/ |
 |_|\_\___/|_| \_\___|\__,_|\__,_|\___|_|

 It's a scroll... It's a codex... It's KOReader!

 [*] Current time: 10/24/22-09:52:20
 [*] Version: v2022.10

ffi.load: libs/libutf8proc.so.2
ffi.load: blitbuffer
ffi.load: SDL2
ffi.load: SDL2
ffi.load: libs/liblodepng.sox8cb6l5i4pl20wgqfm8qbsfkw9a5r64-luajit-2.1.0-2022-10-04/bin/
10/24/22-09:52:21 INFO  initializing for device Linux
10/24/22-09:52:21 INFO  framebuffer resolution: {
  h = 800,
  w = 600
} --[[table: 0x7f6d4b262018]]
ffi.load: libs/libmupdf.so
ffi.load: libs/libwrap-mupdf.so
10/24/22-09:52:21 INFO  Performing one-time migration for 20191129
10/24/22-09:52:21 INFO  Performing one-time migration for 20200421
ffi.load: libs/libfreetype.so.6
ffi.load: libs/libharfbuzz.so.0
ffi.load: libs/libzstd.so.1
10/24/22-09:52:21 INFO  /home/e/.config/koreader/cache/fontlist/fontinfo.dat fopen: No such file or directory -> initializing it
10/24/22-09:52:21 INFO  Performing one-time migration for 20210306 (1/2)
10/24/22-09:52:21 INFO  Performing one-time migration for 20210306 (2/2)
10/24/22-09:52:21 INFO  Performing one-time migration for 20210330
ffi.load: sqlite3
10/24/22-09:52:21 INFO  Performing one-time migration for 20210404
10/24/22-09:52:21 INFO  Performing one-time migration for 20210409
10/24/22-09:52:21 WARN  os.rename: /home/e/.config/koreader/cache/fontinfo.dat: No such file or directory
10/24/22-09:52:21 INFO  Performing one-time migration for 20210412
10/24/22-09:52:21 WARN  os.rename: /home/e/.config/koreader/cache/calibre-libraries.lua: No such file or directory
10/24/22-09:52:21 WARN  os.rename: /home/e/.config/koreader/cache/calibre-books.dat: No such file or directory
10/24/22-09:52:21 INFO  Performing one-time migration for 20210414
10/24/22-09:52:21 WARN  os.remove: /home/e/.config/koreader/cache/calibre/books.dat: No such file or directory
10/24/22-09:52:21 INFO  Performing one-time migration for 20210503 & 20210508
10/24/22-09:52:21 INFO  Performing one-time migration for 20210622
10/24/22-09:52:21 INFO  Performing one-time migration for 20210521
10/24/22-09:52:21 INFO  Performing one-time migration for 20210531
10/24/22-09:52:21 INFO  Performing one-time migration for 20210629
10/24/22-09:52:21 INFO  Performing one-time migration for 20210715
10/24/22-09:52:21 INFO  Performing one-time migration for 20210720
10/24/22-09:52:21 INFO  Performing one-time migration for 20210831
10/24/22-09:52:21 INFO  Performing one-time migration for 20210925
10/24/22-09:52:21 INFO  Performing one-time migration for 20220116
10/24/22-09:52:21 INFO  Performing one-time migration for 20220205
10/24/22-09:52:21 INFO  Performing one-time migration for 20220819
10/24/22-09:52:21 INFO  Performing one-time migration for 20220914
10/24/22-09:52:21 INFO  Performing one-time migration for 20220930
10/24/22-09:52:21 WARN  loadfile: cannot open /home/e/.config/koreader/defaults.persistent.lua: No such file or directory
10/24/22-09:52:21 WARN  os.rename: /home/e/.config/koreader/defaults.persistent.lua: No such file or directory
/nix/store/hx8cb6l5i4pl20wgqfm8qbsfkw9a5r64-luajit-2.1.0-2022-10-04/bin/luajit: frontend/ui/event.lua:33: attempt to call field 'pack' (a nil value)
stack traceback:
        frontend/ui/event.lua:33: in function 'new'
        frontend/ui/uimanager.lua:139: in function 'show'
        ./reader.lua:226: in main chunk
        [C]: at 0x00406300
```
