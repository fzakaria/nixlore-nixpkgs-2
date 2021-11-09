From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.qiling: 1.3.0 -> 1.4.0, unicorn: 1.0.3 -> 2.0.0-rc4
Date: Tue, 09 Nov 2021 23:40:42 +0000
Message-ID: <145273.c964643835@nixpkgs.nixlore.dev>
In-Reply-To: <145273@nixpkgs.nixlore.dev>
References: <145273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145273#issuecomment-964643835
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/gf6gk53b9yjyk4s724nkg0zqsfy8ds7m-unicorn-2.0.0-rc4.drv' failed with exit code 2; last 10 log lines:
  [  0%] Building C object CMakeFiles/unicorn-common.dir/glib_compat/gslice.c.o
  [  0%] Building C object CMakeFiles/unicorn-common.dir/qemu/util/bitmap.c.o
  In file included from /tmp/nix-build-unicorn-2.0.0-rc4.drv-0/source/qemu/util/bitmap.c:12:
  /tmp/nix-build-unicorn-2.0.0-rc4.drv-0/source/qemu/include/qemu/osdep.h:30:10: fatal error: 'config-host.h' file not found
  #include "config-host.h"
           ^~~~~~~~~~~~~~~
  1 error generated.
  make[2]: *** [CMakeFiles/unicorn-common.dir/build.make:216: CMakeFiles/unicorn-common.dir/qemu/util/bitmap.c.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:699: CMakeFiles/unicorn-common.dir/all] Error 2
  make: *** [Makefile:146: all] Error 2
```
