From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprolog: 1.4.5 -> 1.5.0
Date: Sat, 10 Jul 2021 04:42:57 +0000
Message-ID: <129800.c877564775@nixpkgs.nixlore.dev>
In-Reply-To: <129800@nixpkgs.nixlore.dev>
References: <129800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129800#issuecomment-877564775
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129800` at e54730b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gprolog

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/gprolog/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 129800` at e54730b0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gprolog

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/gprolog/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
