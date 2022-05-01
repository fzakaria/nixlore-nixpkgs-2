From: "gsornsen" <gsornsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5base: apple silicon: fails to build
Date: Sun, 01 May 2022 17:18:46 +0000
Message-ID: <130240.c1114290514@nixpkgs.nixlore.dev>
In-Reply-To: <130240@nixpkgs.nixlore.dev>
References: <130240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130240#issuecomment-1114290514
X-GitHub-Login: gsornsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into this on apple silicon

```bash
Info: creating cache file /private/tmp/nix-build-qtbase-5.15.3.drv-0/qtbase-d16bf02/.qmake.cache
Command line: -prefix /nix/store/82dsf3ac7m6vpcwkrw7vd8v8gn2bc6va-qtbase-5.15.3 -plugindir '/nix/store/>
/private/tmp/nix-build-qtbase-5.15.3.drv-0/qtbase-d16bf02/mkspecs/features/mac/toolchain.prf:3: Cannot >
Info: creating stash file /private/tmp/nix-build-qtbase-5.15.3.drv-0/qtbase-d16bf02/.qmake.stash
Project ERROR: Cannot run compiler 'clang++'. Output:
===================
clang version 11.1.0
Target: aarch64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/rb559z09mrinv0w8mm1clss8s6p8k2if-clang-11.1.0/bin
clang-11: warning: no such sysroot directory: '-g0' [-Wmissing-sysroot]
clang-11: warning: no such sysroot directory: '-g0' [-Wmissing-sysroot]
 "/nix/store/rb559z09mrinv0w8mm1clss8s6p8k2if-clang-11.1.0/bin/clang-11" -cc1 -triple x86_64-apple-maco>
error: unknown target CPU 'armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc'
note: valid target CPU values are: nocona, core2, penryn, bonnell, atom, silvermont, slm, goldmont, gol>
===================
Maybe you forgot to setup the environment?
```
