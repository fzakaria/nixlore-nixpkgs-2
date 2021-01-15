From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT4: Init at 2021.01
Date: Fri, 15 Jan 2021 13:49:55 +0000
Message-ID: <109423.c760952747@nixpkgs.nixlore.dev>
In-Reply-To: <109423@nixpkgs.nixlore.dev>
References: <109423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109423#issuecomment-760952747
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building as instructed, and I ran into the following issue.

```
$ git clone https://github.com/samueldr/nixpkgs.git
$ git checkout feature/u-boot-nanopc-t4-rk3399
$ nix-build -j6 -A pkgsCross.aarch64-multiplatform.ubootNanoPCT4

make: *** [Makefile:940: all] Error 2
builder for '/nix/store/fffgk84q7b22qxlzxaxk19ihya32kdm0-aarch64-unknown-linux-gnu-stage-static-gcc-debug-10.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/lh4fnlvzigz78j5kc89w3xg42jx4hzfh-aarch64-unknown-linux-gnu-stage-static-gcc-debug-wrapper-10.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v5blkadz217pm41dq0dvr1xw3w97808d-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ym4vc0269ipxkdwzgdd41wl34cx3y8ks-glibc-2.32-24-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9ps20aawh3l5rxsz2z7v0h1mysapvcya-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k6zm5n5bh369i23ssqmcmjbixnfq65xx-perl-5.32.0-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nxb398h5fvw8cfspgdb1vy0z7gz6ixip-openssl-1.1.1i-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/svmjdfdadrd75cvwg9ad9k11kh04w9s2-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/43bmlkajn1jxqzc6nxprn5pbnbxlbnj7-uboot-nanopc-t4-rk3399_defconfig-2021.01-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/43bmlkajn1jxqzc6nxprn5pbnbxlbnj7-uboot-nanopc-t4-rk3399_defconfig-2021.01-aarch64-unknown-linux-gnu.drv' failed
```

New to Nix, so please let me know if I'm doing something wrong.
