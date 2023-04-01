From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] mbedtls: 2.28.2 -> 2.28.3
Date: Sat, 01 Apr 2023 13:53:15 +0000
Message-ID: <224184.c1492975853@nixpkgs.nixlore.dev>
In-Reply-To: <224184@nixpkgs.nixlore.dev>
References: <224184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224184#issuecomment-1492975853
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 224184` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  obs-studio-plugins.obs-hyperion package failed to build, logs:
```
@nix { "action": "setPhase", "phase": "qtPreHook" }                                                                                           
qtPreHook                                                                                                                                     
@nix { "action": "setPhase", "phase": "unpackPhase" }                                                                                         
unpacking sources                                                                                                                             
unpacking source archive /nix/store/xni5phx4bhmnch6rq5m2znzr2554rwjw-source                                                                   
source root is source                                                                                                                         
@nix { "action": "setPhase", "phase": "patchPhase" }                                                                                          
patching sources                                                                                                                              
@nix { "action": "setPhase", "phase": "configurePhase" }                                                                                      
configuring                                                                                                                                   
fixing cmake files...                                                                                                                         
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_
-- The C compiler identification is GNU 11.3.0                                                                                                
-- The CXX compiler identification is GNU 11.3.0                                                                                              
-- Detecting C compiler ABI info                                                                                                              
-- Detecting C compiler ABI info - done                                                                                                       
-- Check for working C compiler: /nix/store/dkw46jgi8i0bq64cag95v4ywz6g9bnga-gcc-wrapper-11.3.0/bin/gcc - skipped                             
-- Detecting C compile features                                                                                                               
-- Detecting C compile features - done                                                                                                        
-- Detecting CXX compiler ABI info                                                                                                            
-- Detecting CXX compiler ABI info - done                                                                                                     
-- Check for working CXX compiler: /nix/store/dkw46jgi8i0bq64cag95v4ywz6g9bnga-gcc-wrapper-11.3.0/bin/g++ - skipped                           
-- Detecting CXX compile features                                                                                                             
-- Detecting CXX compile features - done                                                                                                      
-- hyperion-obs version: 1.0.1                                                                                                                
-- Performing Test COMPILER_SUPPORTS_CXX11                                                                                                    
-- Performing Test COMPILER_SUPPORTS_CXX11 - Success                                                                                          
-- Performing Test COMPILER_SUPPORTS_CXX0X                                                                                                    
-- Performing Test COMPILER_SUPPORTS_CXX0X - Success                                                                                          
-- Found Libobs: /nix/store/2g7lhgsim39mq9hs9s6mmzainvrq414v-obs-studio-28.1.2/lib/../lib/libobs.so                                           
CMake Deprecation Warning at /nix/store/gbysssra9n681kpqxsn1v46x0ypkv1zw-source/cmake/external/ObsPluginHelpers.cmake:23 (message):           
  You are using an outdated method of adding 'libobs' to your project.  Refer                                                                 
  to the updated wiki on how to build and export 'libobs' and use it in your                                                                  
  plugin projects.                                                                                                                            
Call Stack (most recent call first):                                                                                                          
  cmake/FindLibObs.cmake:98 (include)                                                                                                         
  CMakeLists.txt:116 (include)                                                                                                                
                                                                                                                                              
                                                                                                                                              
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD                                                                                                    
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success                                                                                          
-- Found Threads: TRUE                                                                                                                        
-- OBS: Using modern libobs target                                                                                                            
CMake Error at /nix/store/gbysssra9n681kpqxsn1v46x0ypkv1zw-source/cmake/external/ObsPluginHelpers.cmake:188 (target_compile_options):         
  Cannot specify compile options for target "hyperion-obs" which is not built                                                                 
  by this project.                                                                                                                            
Call Stack (most recent call first):                                                                                                          
  cmake/FindLibObs.cmake:98 (include)                                                                                                         
  CMakeLists.txt:116 (include)                                                                                                                
                                                                                                                                              
                                                                                                                                              
CMake Error at CMakeLists.txt:117 (find_package):                                                                                             
  By not providing "FindLibObs.cmake" in CMAKE_MODULE_PATH this project has                                                                   
  asked CMake to find a package configuration file provided by "LibObs", but                                                                  
  CMake did not find one.                                                                                                                     
                                                                                                                                              
  Could not find a package configuration file provided by "LibObs" with any                                                                   
  of the following names:                                                                                                                     
                                                                                                                                              
    LibObsConfig.cmake                                                                                                                        
    libobs-config.cmake                                                                                                                       
                                                                                                                                              
  Add the installation prefix of "LibObs" to CMAKE_PREFIX_PATH or set                                                                         
  "LibObs_DIR" to a directory containing one of the above files.  If "LibObs"                                                                 
  provides a separate development package or SDK, be sure it has been                                                                         
  installed.                                                                                                                                  
                                                                                                                                              
                                                                                                                                              
-- Configuring incomplete, errors occurred!                                                                                                   
See also "/build/source/build/CMakeFiles/CMakeOutput.log".     
```
  154 packages built:

- bctoolbox
- belcard
- belle-sip
- belr
- bzrtp
- dillo
- dillong
- dislocker
- dolphin-emu
- dolphin-emu-beta
- dolphin-emu-primehack
- gauche
- gaucheBootstrap
- hashlink
- haxe (haxe_4_2)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_3_2
- haxe_3_4
- haxe_4_0
- haxe_4_1
- hiawatha
- hyperion-ng
- imhex
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- liblinphone
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-snes
- libretro.beetle-supafaust
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.blastem
- libretro.bluemsx
- libretro.bsnes
- libretro.bsnes-hd
- libretro.bsnes-mercury
- libretro.bsnes-mercury-balanced
- libretro.bsnes-mercury-performance
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.melonds
- libretro.mesen
- libretro.mesen-s
- libretro.meteor
- libretro.mgba
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.nxengine
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx-rearmed
- libretro.pcsx2
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.puae
- libretro.quicknes
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2005-plus
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.swanstation
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- librist
- lime
- linphone
- lutris
- lutris-free
- mbedtls
- mediastreamer
- mediastreamer-openh264
- msilbc
- nanomq
- neko
- nng
- obs-studio
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.wlrobs
- openrgb
- ortp
- retroarch
- retroarchBare
- retroarchFull
- shadowsocks-libev
- srsran
- trx
- yojimbo
