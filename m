From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2021.0 -> 2022.4
Date: Tue, 06 Dec 2022 22:51:26 +0000
Message-ID: <204643.c1340117931@nixpkgs.nixlore.dev>
In-Reply-To: <204643@nixpkgs.nixlore.dev>
References: <204643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204643#issuecomment-1340117931
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review results on my sistem:
```
1 package marked as broken and skipped:
obs-studio-plugins.obs-hyperion

66 packages failed to build:
adl ani-cli anime-downloader anki ankisyncd arcanPackages.all-wrapped arcanPackages.arcan arcanPackages.arcan-wrapped arcanPackages.cat9-wrapped arcanPackages.durden-wrapped arcanPackages.pipeworld-wrapped arcanPackages.prio-wrapped arcanPackages.xarcan celluloid cplay-ng curseradio dmlive ff2mpv haruna hydrus hypnotix jellyfin-media-player jellyfin-mpv-shim jftui kaffeine kphotoalbum libplacebo libsForQt5.elisa libsForQt5.phonon-backend-vlc libvlc megaglest minitube mnemosyne mpc-qt mpv mpv-unwrapped mpvScripts.mpris mpvpaper obs-studio obs-studio-plugins.input-overlay obs-studio-plugins.looking-glass-obs obs-studio-plugins.obs-backgroundremoval obs-studio-plugins.obs-gstreamer obs-studio-plugins.obs-move-transition obs-studio-plugins.obs-multi-rtmp obs-studio-plugins.obs-nvfbc obs-studio-plugins.obs-pipewire-audio-capture obs-studio-plugins.obs-source-record obs-studio-plugins.obs-vkcapture obs-studio-plugins.wlrobs plex-media-player plex-mpv-shim pympress python310Packages.mpv python310Packages.python-vlc python39Packages.mpv python39Packages.python-vlc qimgv radioboat reaper somafm-cli strawberry stremio sublime-music vlc ytfzf

3 packages built:
shaderc superTuxKart warzone2100
```
```
error: builder for '/nix/store/60j63y8vsi3pdgnvxhhcfdjxhnvy0xvy-libplacebo-4.208.0.drv' failed with exit code 1;
       last 10 log lines:
       > [48/52] Compiling C object src/libplacebo.so.208.p/vulkan_context.c.o
       > [49/52] Compiling C object src/libplacebo.so.208.p/gpu.c.o
       > [50/52] Compiling C++ object src/libplacebo.so.208.p/glsl_glslang.cc.o
       > FAILED: src/libplacebo.so.208.p/glsl_glslang.cc.o
       > g++ -Isrc/libplacebo.so.208.p -Isrc -I../src -Isrc/include -I../src/include -I/nix/store/riyrbq2jmrax729pv78g29hn0h3c2z7z-libunwind-1.6.2-dev/include -I/nix/store/1wh5y93hpv0nfnpz510fv76d8y003xy7-lcms2-2.13.1-dev/include -I/nix/store/yb1k1ibgqpka6qd7bw5nz0g8hr5falb4-shaderc-2022.4-dev/include -I/nix/store/pa3glmfmh83l908wk4gmjdk4dd9v6h7r-vulkan-headers-1.3.231.0/include -I/nix/store/fsr558zz5g4jywai2qvn21y97zmd5p6l-libepoxy-1.5.10-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -Wextra -std=c++11 -Wundef -Wshadow -Wparentheses -Wpointer-arith -fvisibility=hidden -fPIC -pthread -MD -MQ src/libplacebo.so.208.p/glsl_glslang.cc.o -MF src/libplacebo.so.208.p/glsl_glslang.cc.o.d -o src/libplacebo.so.208.p/glsl_glslang.cc.o -c ../src/glsl/glslang.cc
       > ../src/glsl/glslang.cc:224:1: error: cannot convert '<brace-enclosed initializer list>' to 'int' in initialization
       >   224 | };
       >       | ^
       > [51/52] Compiling C object src/libplacebo.so.208.p/renderer.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/60j63y8vsi3pdgnvxhhcfdjxhnvy0xvy-libplacebo-4.208.0.drv'.
```
