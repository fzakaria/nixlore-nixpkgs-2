From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Mon, 02 Nov 2020 16:10:14 +0000
Message-ID: <102378.c720567810@nixpkgs.nixlore.dev>
In-Reply-To: <102378@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#issuecomment-720567810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102378` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python27Packages.pysvn
- python37Packages.pysvn
- python38Packages.pysvn

  3 packages built:

- python27Packages.pycxx
- python37Packages.pycxx
- python38Packages.pycxx
```
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash
Info: Make generate_svn_error_codes.hpp
/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/bin/python3.8 -u generate_svn_error_codes/create_svn_error_codes_hpp.py /nix/store/hhs26sndnd1pgfdjx28laj6z3a0mmpr0-subversion-1.12.2-dev/include/subversion-1
Compile: generate_svn_error_codes/generate_svn_error_codes.cpp into generate_svn_error_codes.o
/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: g++: command not found
make: *** [Makefile:203: generate_svn_error_codes.o] Error 127
```
