From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: fix build on Darwin
Date: Sun, 01 Nov 2020 17:30:05 +0000
Message-ID: <102230.c720123303@nixpkgs.nixlore.dev>
In-Reply-To: <102230@nixpkgs.nixlore.dev>
References: <102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-720123303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

citra https://termbin.com/m2tl

dolphin
```
In file included from /tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/OSX/OSXJoystick.mm:12:
In file included from /tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/OSX/OSXJoystick.h:10:
In file included from /tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/ForceFeedback/ForceFeedbackDevice.h:16:
/tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/ForceFeedback/OSX/DirectInputAdapter.h:19:10: fatal error: 'ForceFeedback/ForceFeedback.h' file not found
#include <ForceFeedback/ForceFeedback.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Source/Core/InputCommon/CMakeFiles/inputcommon.dir/build.make:394: Source/Core/InputCommon/CMakeFiles/inputcommon.dir/ControllerInterface/OSX/OSXJoystick.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/OSX/OSX.mm:17:
In file included from /tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/OSX/OSXJoystick.h:10:
In file included from /tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/ForceFeedback/ForceFeedbackDevice.h:16:
/tmp/nix-build-libretro-dolphin-2020-03-06.drv-0/dolphin-1fbd599/Source/Core/InputCommon/ControllerInterface/ForceFeedback/OSX/DirectInputAdapter.h:19:10: fatal error: 'ForceFeedback/ForceFeedback.h' file not found
#include <ForceFeedback/ForceFeedback.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Source/Core/InputCommon/CMakeFiles/inputcommon.dir/build.make:381: Source/Core/InputCommon/CMakeFiles/inputcommon.dir/ControllerInterface/OSX/OSX.mm.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1670: Source/Core/InputCommon/CMakeFiles/inputcommon.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
```
mame https://termbin.com/8zzw
```
bretro/obj/x64/libretro/src/mame/video/subs.o ../../../../libretro/obj/x64/libretro/src/mame/video/tank8.o ../../../../libretro/obj/x64/libretro/src/mame/video/thunderj.o ../../../../libretro/obj/x64/libretro/src/mame/video/tia.o ../../../../libretro/obj/x64/libretro/src/mame/video/toobin.o ../../../../libretro/obj/x64/libretro/src/mame/video/triplhnt.o ../../../../libretro/obj/x64/libretro/src/mame/video/tunhunt.o ../../../../libretro/obj/x64/libretro/src/mame/video/ultratnk.o ../../../../libretro/obj/x64/libretro/src/mame/video/videopin.o ../../../../libretro/obj/x64/libretro/src/mame/video/vindictr.o ../../../../libretro/obj/x64/libretro/src/mame/video/wolfpack.o ../../../../libretro/obj/x64/libretro/src/mame/video/xybots.o  2>&1 > /dev/null | sed -e '/.o) has no symbols$/d'
make[2]: Leaving directory '/private/tmp/nix-build-libretro-mame-2020-03-06.drv-0/mame-ed987ad/build/projects/retro/mame/gmake-osx-clang'
make[1]: *** [makefile:1432: macosx_x64_clang] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-libretro-mame-2020-03-06.drv-0/mame-ed987ad'
make: *** [Makefile.libretro:175: build] Error 2
```
mame 2016 https://termbin.com/znfj1
