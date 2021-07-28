From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Wed, 28 Jul 2021 17:48:26 +0000
Message-ID: <131833.c888501165@nixpkgs.nixlore.dev>
In-Reply-To: <131833@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#issuecomment-888501165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131833` at 1ad518f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chez-racket

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/ln' doesn't match anything in file './workarea'
Near pkgs/development/compilers/chez-racket/default.nix:52:0:
```
   |
52 |     description  = "Fork of Chez Scheme for Racket";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/cp' doesn't match anything in file './workarea'
Near pkgs/development/compilers/chez-racket/default.nix:52:0:
```
   |
52 |     description  = "Fork of Chez Scheme for Racket";
   | ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/chez-racket/default.nix:25:3:
```
   |
25 |   patchPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/chez-racket/default.nix:43:3:
```
   |
43 |   configurePhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 131833` at 9b3c4bee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chez-racket
