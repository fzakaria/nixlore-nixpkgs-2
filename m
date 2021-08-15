From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprolog: replace name with pname&version
Date: Sun, 15 Aug 2021 23:26:00 +0000
Message-ID: <134149.c899126475@nixpkgs.nixlore.dev>
In-Reply-To: <134149@nixpkgs.nixlore.dev>
References: <134149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134149#issuecomment-899126475
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134149` at 334e5a2b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gprolog

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/gprolog/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 134149` at 334e5a2b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gprolog

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/gprolog/default.nix:17:3:
```
   |
17 |   patchPhase = ''
   |   ^
```
