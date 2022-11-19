From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: fix build for aarch64
Date: Sat, 19 Nov 2022 21:51:45 +0000
Message-ID: <201971.c1320976946@nixpkgs.nixlore.dev>
In-Reply-To: <201971@nixpkgs.nixlore.dev>
References: <201971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201971#issuecomment-1320976946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope.
```
SonyHeadphonesClient-aarch64-linux> building
SonyHeadphonesClient-aarch64-linux> build flags: -j80 SHELL=/nix/store/99bgmihz5ybclg11h00nm9lgqmsfhp4p-bash-5.1-p16/bin/bash
SonyHeadphonesClient-aarch64-linux> [  5%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/BluetoothWrapper.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 11%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/ByteMagic.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 16%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/CommandSerializer.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 22%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/TimedMessageQueue.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 27%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/CrossPlatformGUI.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 33%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/Headphones.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 38%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/imgui/imgui.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 44%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/imgui/imgui_draw.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 50%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/imgui/imgui_tables.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 55%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/imgui/imgui_widgets.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 61%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/linux/DBusHelper.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 66%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/CascadiaCodeFont.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 72%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/linux/LinuxGUI.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 77%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/linux/LinuxBluetoothConnector.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 83%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/linux/main.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 88%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/imgui/backends/imgui_impl_glfw.cpp.o
SonyHeadphonesClient-aarch64-linux> [ 94%] Building CXX object CMakeFiles/SonyHeadphonesClient.dir/imgui/backends/imgui_impl_opengl3.cpp.o
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CommandSerializer.h:2,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/CommandSerializer.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CommandSerializer.h:2,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/BluetoothWrapper.h:4,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/BluetoothWrapper.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CrossPlatformGUI.h:4,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/CrossPlatformGUI.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/linux/LinuxBluetoothConnector.h:4,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/linux/LinuxBluetoothConnector.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CommandSerializer.h:2,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/BluetoothWrapper.h:4,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/linux/LinuxGUI.h:3,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/linux/main.cpp:2:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CommandSerializer.h:2,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/BluetoothWrapper.h:4,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/linux/LinuxGUI.h:3,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/linux/LinuxGUI.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CommandSerializer.h:2,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/BluetoothWrapper.h:4,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/Headphones.h:2,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/Headphones.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:244: CMakeFiles/SonyHeadphonesClient.dir/linux/LinuxBluetoothConnector.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> make[2]: *** Waiting for unfinished jobs....
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:76: CMakeFiles/SonyHeadphonesClient.dir/BluetoothWrapper.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/Headphones.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Headphones.h:43:79: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>    43 |  Property<SOUND_POSITION_PRESET> _surroundPosition = { SOUND_POSITION_PRESET::OUT_OF_RANGE, SOUND_POSITION_PRESET::OFF };
SonyHeadphonesClient-aarch64-linux>       |                                                                               ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:104: CMakeFiles/SonyHeadphonesClient.dir/CommandSerializer.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/ByteMagic.h:9,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/ByteMagic.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Constants.h:121:25: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>   121 |  SOUND_POSITION_PRESET::OUT_OF_RANGE
SonyHeadphonesClient-aarch64-linux>       |                         ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:146: CMakeFiles/SonyHeadphonesClient.dir/Headphones.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:90: CMakeFiles/SonyHeadphonesClient.dir/ByteMagic.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:272: CMakeFiles/SonyHeadphonesClient.dir/linux/main.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CrossPlatformGUI.h:12,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/CrossPlatformGUI.cpp:1:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Headphones.h:43:79: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>    43 |  Property<SOUND_POSITION_PRESET> _surroundPosition = { SOUND_POSITION_PRESET::OUT_OF_RANGE, SOUND_POSITION_PRESET::OFF };
SonyHeadphonesClient-aarch64-linux>       |                                                                               ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> In file included from /build/source/Client/CrossPlatformGUI.h:12,
SonyHeadphonesClient-aarch64-linux>                  from /build/source/Client/linux/LinuxGUI.cpp:10:
SonyHeadphonesClient-aarch64-linux> /build/source/Client/Headphones.h:43:79: error: 'OUT_OF_RANGE' is not a member of 'SOUND_POSITION_PRESET'
SonyHeadphonesClient-aarch64-linux>    43 |  Property<SOUND_POSITION_PRESET> _surroundPosition = { SOUND_POSITION_PRESET::OUT_OF_RANGE, SOUND_POSITION_PRESET::OFF };
SonyHeadphonesClient-aarch64-linux>       |                                                                               ^~~~~~~~~~~~
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:258: CMakeFiles/SonyHeadphonesClient.dir/linux/LinuxGUI.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> make[2]: *** [CMakeFiles/SonyHeadphonesClient.dir/build.make:132: CMakeFiles/SonyHeadphonesClient.dir/CrossPlatformGUI.cpp.o] Error 1
SonyHeadphonesClient-aarch64-linux> make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/SonyHeadphonesClient.dir/all] Error 2
SonyHeadphonesClient-aarch64-linux> make: *** [Makefile:91: all] Error 2
