From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft2-clone: 1.36 -> 1.37
Date: Sun, 01 Nov 2020 13:02:29 +0000
Message-ID: <102338.c720084655@nixpkgs.nixlore.dev>
In-Reply-To: <102338@nixpkgs.nixlore.dev>
References: <102338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102338#issuecomment-720084655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102338` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ft2-clone
```
[ 89%] Building C object CMakeFiles/ft2-clone.dir/src/mixer/ft2_silence_mix.c.o
[ 91%] Building C object CMakeFiles/ft2-clone.dir/src/mixer/ft2_windowed_sinc.c.o
[ 92%] Building CXX object CMakeFiles/ft2-clone.dir/src/rtmidi/RtMidi.cpp.o
/tmp/nix-build-ft2-clone-1.37.drv-0/source/src/rtmidi/RtMidi.cpp:1479:10: fatal error: 'alsa/asoundlib.h' file not found
#include <alsa/asoundlib.h>
         ^~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/ft2-clone.dir/build.make:784: CMakeFiles/ft2-clone.dir/src/rtmidi/RtMidi.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:95: CMakeFiles/ft2-clone.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
@fgaz
