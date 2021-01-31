From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Sun, 31 Jan 2021 07:46:51 +0000
Message-ID: <103816.c770341842@nixpkgs.nixlore.dev>
In-Reply-To: <103816@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#issuecomment-770341842
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/8d22jdnmj2ljzplh867sg0l3zski4a7g-vendor-reset-0.1.0-4.14.217.drv' failed with exit code 2; last 10 log lines:
  /build/source/src/ftrace.c:55:8: error: implicit declaration of function 'within_module' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
     55 |   if (!within_module(parent_ip, THIS_MODULE))
        |        ^~~~~~~~~~~~~
  cc1: some warnings being treated as errors
  make[4]: *** [/nix/store/594ghcknkl3m1lgr204zn9sk77rmq68p-linux-4.14.217-dev/lib/modules/4.14.217/source/scripts/Makefile.build:327: /build/source/src/ftrace.o] Error 1
  make[3]: *** [/nix/store/594ghcknkl3m1lgr204zn9sk77rmq68p-linux-4.14.217-dev/lib/modules/4.14.217/source/Makefile:1552: _module_/build/source] Error 2
  make[2]: *** [Makefile:146: sub-make] Error 2
  make[1]: *** [Makefile:24: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/594ghcknkl3m1lgr204zn9sk77rmq68p-linux-4.14.217-dev/lib/modules/4.14.217/build'
  make: *** [Makefile:8: build] Error 2
builder for '/nix/store/zd6d2q0yyxq8bv553jjm87hlww30w0ys-vendor-reset-0.1.0-4.4.253.drv' failed with exit code 2; last 10 log lines:
  /build/source/src/vendor-reset-dev.c:70:5: note: in expansion of macro 'vr_warn'
     70 |     vr_warn(&vdev, "failed to reset device\n");
        |     ^~~~~~~
  cc1: some warnings being treated as errors
  make[4]: *** [/nix/store/v1fy372b89y54qkn5a6vbdg7905sri41-linux-4.4.253-dev/lib/modules/4.4.253/source/scripts/Makefile.build:278: /build/source/src/vendor-reset-dev.o] Error 1
  make[3]: *** [/nix/store/v1fy372b89y54qkn5a6vbdg7905sri41-linux-4.4.253-dev/lib/modules/4.4.253/source/Makefile:1453: _module_/build/source] Error 2
  make[2]: *** [Makefile:152: sub-make] Error 2
  make[1]: *** [Makefile:24: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/v1fy372b89y54qkn5a6vbdg7905sri41-linux-4.4.253-dev/lib/modules/4.4.253/build'
  make: *** [Makefile:8: build] Error 2
builder for '/nix/store/np81jdffj8pbsybh3k7v02lqkvgakmwg-vendor-reset-0.1.0-4.9.253.drv' failed with exit code 2; last 10 log lines:
  /build/source/src/ftrace.c:55:8: error: implicit declaration of function 'within_module' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
     55 |   if (!within_module(parent_ip, THIS_MODULE))
        |        ^~~~~~~~~~~~~
  cc1: some warnings being treated as errors
  make[4]: *** [/nix/store/xrvsyx3d4sfziy4j4232q5my2ihhq2yv-linux-4.9.253-dev/lib/modules/4.9.253/source/scripts/Makefile.build:305: /build/source/src/ftrace.o] Error 1
  make[3]: *** [/nix/store/xrvsyx3d4sfziy4j4232q5my2ihhq2yv-linux-4.9.253-dev/lib/modules/4.9.253/source/Makefile:1544: _module_/build/source] Error 2
  make[2]: *** [Makefile:152: sub-make] Error 2
  make[1]: *** [Makefile:24: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/xrvsyx3d4sfziy4j4232q5my2ihhq2yv-linux-4.9.253-dev/lib/modules/4.9.253/build'
  make: *** [Makefile:8: build] Error 2
builder for '/nix/store/ixx2c9xrak9f02i2nwfvzzq4d71p2n4a-linux-config-5.4.93.drv' failed with exit code 1; last 10 log lines:
  applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
  patching file net/bridge/br_private.h
  Hunk #1 succeeded at 46 (offset 7 lines).
  applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch
  patching file security/keys/request_key.c
  applying patch /nix/store/2lr5rrl7ipi8yf0vw8bacqxv1xaw7gph-rtl8761b-support.patch
  patching file drivers/bluetooth/btrtl.c
  Hunk #1 FAILED at 130.
  Hunk #2 succeeded at 255 (offset 4 lines).
  1 out of 2 hunks FAILED -- saving rejects to file drivers/bluetooth/btrtl.c.rej
cannot build derivation '/nix/store/pfr36kx1ap09smy1d5qh289bcj5zh2ri-linux-5.4.93.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2ma45i61qpilj72jc3n6css6r92yda22-vendor-reset-0.1.0-5.4.93.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2s8dzk9bsw9sg8g0k8qz8qq42cbf06a7-env.drv': 4 dependencies couldn't be built
error: --- Error -------------------------------------------------------------------------------------------------- nix
build of '/nix/store/2s8dzk9bsw9sg8g0k8qz8qq42cbf06a7-env.drv' failed

```
