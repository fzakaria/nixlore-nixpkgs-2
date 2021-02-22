From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix build on musl platforms
Date: Mon, 22 Feb 2021 07:06:25 +0000
Message-ID: <112096.c783143041@nixpkgs.nixlore.dev>
In-Reply-To: <112096@nixpkgs.nixlore.dev>
References: <112096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112096#issuecomment-783143041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me

```
checking target system type... x86_64-unknown-linux-musl
checking LIBRARY_PATH variable... ok
checking GCC_EXEC_PREFIX variable... ok
checking whether to place generated files in the source directory... no
checking whether a default linker was specified... yes (/nix/store/i65hb5xxr0pzzq0m3fl7s5hpwgbslgqh-x86_64-unknown-linux-musl-binutils-wrapper-2.35.1/bin/x86_64-unknown-linux-musl-ld)
configure: error: cannot execute: /nix/store/i65hb5xxr0pzzq0m3fl7s5hpwgbslgqh-x86_64-unknown-linux-musl-binutils-wrapper-2.35.1/bin/x86_64-unknown-linux-musl-as: check --with-as or env. var. DEFAULT_ASSEMBLER
make[1]: *** [Makefile:4315: configure-gcc] Error 1
make[1]: Leaving directory '/build/build'
make: *** [Makefile:940: all] Error 2
builder for '/nix/store/bz9m5j0sfch9pgyqcrwxa2xbm3v5gmih-x86_64-unknown-linux-musl-stage-static-gcc-10.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/ix7p8xhfgnsig6g67jcqvw4j015h1cjp-x86_64-unknown-linux-musl-stage-static-gcc-wrapper-10.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nkpawp4vxsq0isz9axv8i7kfqcygyndb-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4fvjxr5z9p4gy9av7vh6x1z9dilawb02-musl-1.2.1-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cfhnfhwn3fc29cmlh2s0z9kvm8w9apiy-x86_64-unknown-linux-musl-stage-final-gcc-wrapper-10.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r2gsfrfk11wbp1vly8n6v9933ziqsj0k-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pfjrqff642cmb8gf3xalnw9s6l15snsc-busybox-1.32.1-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xva77kx4znpz3brvrmnjqzjnxkxrlvq2-nix-2.3.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xva77kx4znpz3brvrmnjqzjnxkxrlvq2-nix-2.3.10.drv' failed
```
