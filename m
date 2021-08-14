From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bigloo 4.3h -> 4.4b - hop: 3.3.0 -> 3.4.4
Date: Sat, 14 Aug 2021 09:06:08 +0000
Message-ID: <133853.c898868694@nixpkgs.nixlore.dev>
In-Reply-To: <133853@nixpkgs.nixlore.dev>
References: <133853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133853#issuecomment-898868694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133853` at 2f4c2f20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bigloo
- hop

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/bigloo/default.nix:31:3:
```
   |
31 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 133853` at 2f4c2f20 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bigloo
- hop

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/bigloo/default.nix:31:3:
```
   |
31 |   patchPhase = ''
   |   ^
```
