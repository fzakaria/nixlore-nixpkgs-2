From: "dinkopehar" <dinkopehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_crystal:_1.2.2_=E2=86=92_1.3.2?=
Date: Wed, 26 Jan 2022 17:13:01 +0000
Message-ID: <156882.c1022410852@nixpkgs.nixlore.dev>
In-Reply-To: <156882@nixpkgs.nixlore.dev>
References: <156882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156882#issuecomment-1022410852
X-GitHub-Login: dinkopehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first time trying to contribute to nix packages. I just bumped crystal version to 1.3.2 . I tried to build it using `nix-build -A crystal_1_3` or `nix-build -A crystal`, but I get a traceback:

```
...
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash CRYSTAL_CONFIG_VERSION=1.0.0 all docs
/nix/store/2kh3c4v2vf6d6xg6c9n8zvfpwf3zzwca-bash-5.1-p12/bin/bash: src/llvm/ext/find-llvm-config: /bin/sh: bad interpreter: No such file or directory
Makefile:58: *** Could not locate compatible llvm-config, make sure it is installed and in your PATH, or set LLVM_CONFIG. Compatible versions: 11.1 11.0 10.0 9.0 8.0 7.1 6.0 5.0 4.0 3.9 3.8.  Stop.
...
```

but I don't see it when I build as `nix-build -A crystal_1_2` . If someone can help me test locally correctly, what command is used, I can check (maybe @fabianhjr) . Thank you and I would like to use latest version of Crystal, I hope.
