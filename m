From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Tue, 21 Feb 2023 09:23:01 +0000
Message-ID: <197418.c1438134697@nixpkgs.nixlore.dev>
In-Reply-To: <197418@nixpkgs.nixlore.dev>
References: <197418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197418#issuecomment-1438134697
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crashed at 2023.01
```
---------------------------------------------
                launching...
  _  _____  ____                _
 | |/ / _ \|  _ \ ___  __ _  __| | ___ _ __
 | ' / | | | |_) / _ \/ _` |/ _` |/ _ \ '__|
 | . \ |_| |  _ <  __/ (_| | (_| |  __/ |
 |_|\_\___/|_| \_\___|\__,_|\__,_|\___|_|

 It's a scroll... It's a codex... It's KOReader!

 [*] Current time: 02/21/23-17:22:18
 [*] Version: v2023.01

ffi.load: libs/libutf8proc.so.2
ffi.load: blitbuffer
ffi.load: SDL2
ffi.load: SDL2
Starting SDL in /nix/store/48l8j2xzqvnhvgx2l99ydqxbdhqy91rr-luajit-2.1.0-2022-10-04/bin/
SDL: no gamecontrollers connected
ffi.load: libs/liblodepng.so
02/21/23-17:22:18 INFO  initializing for device Linux 
02/21/23-17:22:18 INFO  framebuffer resolution: {
  h = 1492,
  w = 2558
} --[[table: 0x7f2cff7696e0]] 
ffi.load: libs/libmupdf.so
ffi.load: libs/libwrap-mupdf.so
02/21/23-17:22:18 INFO  Performing one-time migration for 20220914 
02/21/23-17:22:18 INFO  Performing one-time migration for 20220930 
02/21/23-17:22:18 WARN  loadfile: cannot open /home/yswtrue/.config/koreader/defaults.persistent.lua: No such file or directory 
02/21/23-17:22:18 WARN  os.rename: /home/yswtrue/.config/koreader/defaults.persistent.lua: No such file or directory 
02/21/23-17:22:18 INFO  Performing one-time migration for 20221027 
ffi.load: libs/libfreetype.so.6
ffi.load: libs/libharfbuzz.so.0
ffi.load: libs/libzstd.so.1
02/21/23-17:22:18 INFO  /home/yswtrue/.config/koreader/cache/fontlist/fontinfo.dat fopen: No such file or directory -> initializing it 
/nix/store/48l8j2xzqvnhvgx2l99ydqxbdhqy91rr-luajit-2.1.0-2022-10-04/bin/luajit: ./ffi/util.lua:725: attempt to call field 'pack' (a nil value)
stack traceback:
        ./ffi/util.lua:725: in function 'T'
        frontend/ui/quickstart.lua:48: in main chunk
        [C]: in function 'require'
        ./reader.lua:274: in main chunk
        [C]: at 0x004062c0
```
