From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 11:36:27 +0000
Message-ID: <133482.c896752381@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896752381
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next I have a failure on `nix log /nix/store/d647781w73bfyzzxwn8vwjvj7nc5p7x7-nix-perl-2.4pre20210802_47e96bb.drv`
not sure this is supposed to be fixed, perhaps this is why hydra unstable doesn't build on darwin.

```
build flags: SHELL=/nix/store/715y5lnw12vdcc3hh9sc9vbkdi6c83x6-bash-4.4-p23/bin/bash
  GEN    Makefile.config
  GEN    lib/Nix/Store.cc
  CXX    lib/Nix/Store.o
  LD     lib/Nix/Store.dylib
ld: file not found: /System/Library/Frameworks/Security.framework/Versions/A/Security for architecture x86
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [mk/lib.mk:117: lib/Nix/Store.dylib] Error 1
```
