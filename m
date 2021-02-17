From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 20:22:11 +0000
Message-ID: <113402.c780829141@nixpkgs.nixlore.dev>
In-Reply-To: <113402@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#issuecomment-780829141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build . -A pkgsCross.aarch64-multiplatform.zasm

```
configuring
building
g++ -c -m64      -pipe -Os -Wall -DNDEBUG -DQT_NO_DEBUG -D_REENTRANT -std=c++11 -Wno-multichar -I. -I.. -I../Source -I../Libraries -o Error.o ../Source/Error.cpp
make: g++: No such file or directory
make: *** [Makefile:64: Error.o] Error 127
builder for '/nix/store/vds63bafys60fdrb4i37nijmx1sw5q9x-zasm-4.2.6-aarch64-unknown-linux-gnu.drv' failed with exit code 2
error: build of '/nix/store/vds63bafys60fdrb4i37nijmx1sw5q9x-zasm-4.2.6-aarch64-unknown-linux-gnu.drv' failed
```
