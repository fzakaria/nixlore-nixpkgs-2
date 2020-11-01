From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: fix build on Darwin
Date: Sun, 01 Nov 2020 15:10:02 +0000
Message-ID: <102230.c720103100@nixpkgs.nixlore.dev>
In-Reply-To: <102230@nixpkgs.nixlore.dev>
References: <102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-720103100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102230` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libretro.mupen64plus

  10 packages failed to build:

- libretro.beetle-psx-hw
- libretro.citra
- libretro.fbalpha2012
- libretro.fbneo
- libretro.mame
- libretro.mame2016
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.vecx

  61 packages built:

- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-snes
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.bluemsx
- libretro.bsnes-mercury
- libretro.desmume
- libretro.desmume2015
- libretro.dosbox
- libretro.eightyone
- libretro.fceumm
- libretro.fmsx
- libretro.freeintv
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mesen
- libretro.meteor
- libretro.mgba
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx_rearmed
- libretro.prboom
- libretro.prosystem
- libretro.quicknes
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.tgbdual
- libretro.tic80
- libretro.vba-m
- libretro.vba-next
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarchBare

beetle-psx-hw
```
CXX parallel-psx/vulkan/vulkan.cpp
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
CXX parallel-psx/vulkan/shader.cpp
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
CXX parallel-psx/vulkan/wsi.cpp
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
parallel-psx/vulkan/wsi_timing.cpp:241:35: error: use of undeclared identifier 'TIMER_ABSTIME'
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, nullptr);
                                         ^
1 error generated.
make: *** [Makefile:654: parallel-psx/vulkan/wsi_timing.o] Error 1
make: *** Waiting for unfinished jobs....
CXX parallel-psx/SPIRV-Cross/spirv_cfg.cpp
CXX parallel-psx/SPIRV-Cross/spirv_cross.cpp
1 warning generated.
CXX mednafen/psx/gpu.cpp
```
citra
```
/tmp/nix-build-libretro-citra-2020-03-06.drv-0/citra-84f31e9/src/common/string_util.cpp:20:10: fatal error: 'iconv.h' file not found                                                        #include <iconv.h>                                                                                                                                                                                   ^~~~~~~~~                                                                                                                                                                          1 error generated.                                                                                                                                                                          make[2]: *** [src/common/CMakeFiles/common.dir/build.make:212: src/common/CMakeFiles/common.dir/string_util.cpp.o] Error 1                                                                  make[1]: *** [CMakeFiles/Makefile2:734: src/common/CMakeFiles/common.dir/all] Error 2                                                                                                       make[1]: *** Waiting for unfinished jobs....
```
fbalpha2012
```
[0;1;32m                                                                                                 ~~~~~~  ^~~~~
[0m5 warnings generated.
[1msrc/burn/snd/ymf278b.c:429:13: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YMF278B:  Port A write %02x, %02x\n", reg, data);
[0;1;32m                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ymf278b.c:429:52: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YMF278B:  Port A write %02x, %02x\n", reg, data);
[0;1;32m                                                                        ^~~
[0m[1msrc/burn/snd/ymf278b.c:429:57: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YMF278B:  Port A write %02x, %02x\n", reg, data);
[0;1;32m                                                                             ^~~~
[0m[1msrc/burn/snd/ymf278b.c:437:11: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
        logerror("YMF278B:  Port B write %02x, %02x\n", reg, data);
[0;1;32m                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ymf278b.c:437:50: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
        logerror("YMF278B:  Port B write %02x, %02x\n", reg, data);
[0;1;32m                                                        ^~~
[0m[1msrc/burn/snd/ymf278b.c:437:55: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
        logerror("YMF278B:  Port B write %02x, %02x\n", reg, data);
[0;1;32m                                                             ^~~~
[0m5 warnings generated.
6 warnings generated.
19 warnings generated.
[1msrc/burn/snd/dac.cpp:58:30: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'lbuf' [-Wunsequenced][0m
                        *lbuf++ = *lbuf + lOut;
[0;1;32m                             ^     ~~~~
[0m[1msrc/burn/snd/dac.cpp:59:9: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'rbuf' [-Wunsequenced][0m
                        *rbuf++ = *rbuf + rOut;
[0;1;32m                             ^     ~~~~
[0m[1msrc/burn/snd/dac.cpp:62:39: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'lbuf' [-Wunsequenced][0m
                while (length--) *lbuf++ = *lbuf + lOut;
[0;1;32m                                      ^     ~~~~
[0m[1msrc/burn/snd/dac.cpp:64:39: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'rbuf' [-Wunsequenced][0m
                while (length--) *rbuf++ = *rbuf + rOut;
[0;1;32m                                      ^     ~~~~
[0m4 warnings generated.
[1msrc/burn/snd/k054539.cpp:375:3: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:3: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                ^~~~~~
[0m[0;32m                static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:11: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                        ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:11: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                        ^~~~~~
[0m[0;32m                        static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:19: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:19: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                ^~~~~~
[0m[0;32m                                static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:27: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                        ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:27: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                        ^~~~~~
[0m[0;32m                                        static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:35: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:35: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                ^~~~~~
[0m[0;32m                                                static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:43: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                        ^~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:43: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                        ^~~~~
[0m[0;32m                                                        static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:50: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                               ^~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:50: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                               ^~~~~
[0m[0;32m                                                               static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:57: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                                      ^~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:57: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                                      ^~~~~
[0m[0;32m                                                                      static_cast<INT16>( )
[0m8 errors generated.
make: *** [makefile.libretro:800: src/burn/snd/k054539.o] Error 1
make: *** Waiting for unfinished jobs....
```
fbneo
```
clang-7: error: unsupported argument '4' to option 'flto='
clang-7: warning: -Wl,--gc-sections: 'linker' input unused [-Wunused-command-line-argument]
clang-7: warning: optimization flag '-frounding-math' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fwhole-program' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-fuse-linker-plugin' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-jumps=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-falign-loops=1' is not supported [-Wignored-optimization-argument]
clang-7: warning: optimization flag '-ffloat-store' is not supported [-Wignored-optimization-argument]
make: *** [Makefile:672: ../../burner/libretro/libretro-common/file/file_path.o] Error 1
make: *** Waiting for unfinished jobs....
clang-7: error: unsupported argument '4' to option 'flto='
clang-7: warning: -Wl,--gc-sections: 'linker' input unused [-Wunused-command-line-argument]
clang-7: error: unsupported argument '4' to option 'flto='
```
mame https://termbin.com/li6zd

mame2016 https://termbin.com/smc4z

picodrive
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/hx3s9zv2j721q5q4s93c7i1g86jq78rq-picodrive-600894e
source root is picodrive-600894e
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: ''
please install libsdl (libsdl1.2-dev)
```
play
```
In file included from /tmp/nix-build-libretro-play-2020-03-06.drv-0/play--884ae3b/deps/Framework/src/PathUtils.cpp:54:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:13:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:15:
In file included from /nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/dispatch/dispatch.h:48:
/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/os/object.h:75:9: fatal error: 'objc/NSObject.h' file not found
#import <objc/NSObject.h>
        ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/build.make:576: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/__/__/src/PathUtils.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 16%] Building CXX object Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/__/__/src/string_cast.cpp.o
[ 16%] Building CXX object Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/__/__/src/string_cast_sjis.cpp.o
In file included from /tmp/nix-build-libretro-play-2020-03-06.drv-0/play--884ae3b/deps/Framework/src/string_cast_sjis.cpp:6:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CoreFoundation.h:60:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFPropertyList.h:13:
In file included from /nix/store/h8bxssyz2yb0z579dwc1i1544kn82mff-apple-framework-CoreFoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFStream.h:15:
In file included from /nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/dispatch/dispatch.h:48:
/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/os/object.h:75:9: fatal error: 'objc/NSObject.h' file not found
#import <objc/NSObject.h>
        ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/build.make:654: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/__/__/src/string_cast_sjis.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:405: Source/ui_libretro/Source/Framework/CMakeFiles/Framework.dir/all] Error 2
make: *** [Makefile:114: all] Error 2
```
ppsspp
```
[ 98%] Built target Core
Scanning dependencies of target ppsspp_libretro
[ 98%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/LibretroGraphicsContext.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/libretro.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/libretro_vulkan.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/LibretroVulkanContext.cpp.o
[ 99%] Building CXX object libretro/CMakeFiles/ppsspp_libretro.dir/LibretroGLContext.cpp.o
[100%] Linking CXX shared library ../lib/ppsspp_libretro.dylib
ld: warning: passed two min versions (10.7.0, 10.12) for platform macOS. Using 10.12.
ld: unknown option: -Bsymbolic
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [libretro/CMakeFiles/ppsspp_libretro.dir/build.make:194: lib/ppsspp_libretro.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:1298: libretro/CMakeFiles/ppsspp_libretro.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
vecx https://termbin.com/rlipp
