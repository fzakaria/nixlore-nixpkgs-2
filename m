From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.03 -> 2022.03.1
Date: Sun, 27 Mar 2022 08:41:47 +0000
Message-ID: <165900.r922421701@nixpkgs.nixlore.dev>
In-Reply-To: <165900@nixpkgs.nixlore.dev>
References: <165900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165900#pullrequestreview-922421701
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It worked.
```
[nix-shell:~/.cache/nixpkgs-review/pr-165900]$ ./results/koreader/bin/koreader ~/Downloads/StateoftheEdgeReport_2021.pdf
---------------------------------------------
                launching...
  _  _____  ____                _
 | |/ / _ \|  _ \ ___  __ _  __| | ___ _ __
 | ' / | | | |_) / _ \/ _` |/ _` |/ _ \ '__|
 | . \ |_| |  _ <  __/ (_| | (_| |  __/ |
 |_|\_\___/|_| \_\___|\__,_|\__,_|\___|_|

 It's a scroll... It's a codex... It's KOReader!

 [*] Current time: 03/27/22-16:40:20
 [*] Version: v2022.03.1

ffi.load: blitbuffer
ffi.load: SDL2
ffi.load: SDL2
Starting SDL in /nix/store/1q7yc0jafail5gpq5kc7bqs75hjbdn7z-luajit-2.1.0-2021-10-27/bin/
SDL: no gamecontrollers connected
ffi.load: libs/liblodepng.so
03/27/22-16:40:24 INFO  initializing for device Linux
03/27/22-16:40:24 INFO  framebuffer resolution: {
    ["h"] = 1538,
    ["w"] = 1367,
}
ffi.load: libs/libmupdf.so
ffi.load: libs/libwrap-mupdf.so
ffi.load: libs/libfreetype.so.6
ffi.load: libs/libharfbuzz.so.0
ffi.load: libs/libzstd.so.1
ffi.load: libs/libutf8proc.so.2
03/27/22-16:40:33 INFO  opening file /home/e/Downloads/StateoftheEdgeReport_2021.pdf
ffi.load: libs/liblept.so.5
ffi.load: libs/libk2pdfopt.so.2
03/27/22-16:40:39 INFO  Loading plugins from directory: plugins
ffi.load: sqlite3
03/27/22-16:40:40 INFO  Loading plugins from directory: /home/e/.config/koreader/plugins/
03/27/22-16:40:42 INFO  setting zoom mode to pagewidth
03/27/22-16:40:42 WARN  Running low on memory (~5%, ~848.15/15480 MiB), evicting half of the cache...
03/27/22-16:40:42 WARN  Running low on memory (~5%, ~800.01/15480 MiB), evicting half of the cache...
03/27/22-16:40:42 WARN  Running low on memory (~5%, ~777.96/15480 MiB), evicting half of the cache...
03/27/22-16:40:42 WARN  Running low on memory (~4%, ~725.10/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~702.45/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~709.70/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~716.96/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~708.17/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~705.36/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~705.25/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~704.16/15480 MiB), evicting half of the cache...
03/27/22-16:40:43 INFO  GestureDetector:probeClockSource: Touch event timestamps appear to use CLOCK_MONOTONIC
03/27/22-16:40:43 WARN  Running low on memory (~4%, ~672.49/15480 MiB), evicting half of the cache...
03/27/22-16:40:53 WARN  Running low on memory (~4%, ~772.09/15480 MiB), evicting half of the cache...
03/27/22-16:40:54 WARN  Running low on memory (~5%, ~822.88/15480 MiB), evicting half of the cache...
```

Reviewed-by: contrun <contrun@users.noreply.github.com>
