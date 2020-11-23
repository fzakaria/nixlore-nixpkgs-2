From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: fix update generation
Date: Mon, 23 Nov 2020 21:29:13 +0000
Message-ID: <103710.c732437454@nixpkgs.nixlore.dev>
In-Reply-To: <103710@nixpkgs.nixlore.dev>
References: <103710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103710#issuecomment-732437454
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other build fails on stagning as well
```
/nix/store/34fl1m68z7f2iqk0zby211i80daf4xb3-libXvMC-1.0.12-dev/include/X11/extensions/XvMClib.h:5:10: fatal error: X11/extensions/Xvlib.h: No such file or directory
    5 | #include <X11/extensions/Xvlib.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [Makefile:466: libchromeXvMCPro_la-viaXvMC.lo] Error 1
make[4]: *** [Makefile:452: libchromeXvMCPro_la-viaLowLevelPro.lo] Error 1
make[4]: *** [Makefile:438: libchromeXvMC_la-viaXvMC.lo] Error 1
make[4]: Leaving directory '/build/xf86-video-openchrome-0.6.0/src/xvmc'
make[3]: *** [Makefile:503: all-recursive] Error 1
make[3]: Leaving directory '/build/xf86-video-openchrome-0.6.0/src'
make[2]: *** [Makefile:368: all] Error 2
make[2]: Leaving directory '/build/xf86-video-openchrome-0.6.0/src'
make[1]: *** [Makefile:347: all-recursive] Error 1
make[1]: Leaving directory '/build/xf86-video-openchrome-0.6.0'
make: *** [Makefile:278: all] Error 2
builder for '/nix/store/0d8n7qgnc89m7b2i9fhza4772x0c9vak-xf86-video-openchrome-0.6.0.drv' failed with exit code 2
error: build of '/nix/store/0d8n7qgnc89m7b2i9fhza4772x0c9vak-xf86-video-openchrome-0.6.0.drv' failed
```
