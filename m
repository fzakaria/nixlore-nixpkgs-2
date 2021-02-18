From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_acgtk:_1.5.1_=E2=86=92_1.5.2?=
Date: Thu, 18 Feb 2021 08:04:48 +0000
Message-ID: <113558.c781136209@nixpkgs.nixlore.dev>
In-Reply-To: <113558@nixpkgs.nixlore.dev>
References: <113558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113558#issuecomment-781136209
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113558` at ad1a02d0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- acgtk <https://gist.github.com/8d8590587920ed18e86652afb21d31e7>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/science/logic/acgtk/default.nix:17:3:
```
   |
17 |   buildPhase = "dune build --profile=release";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/logic/acgtk/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113558` at ad1a02d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- acgtk <https://gist.github.com/6c40c103280104e649301b45f208e194>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/science/logic/acgtk/default.nix:17:3:
```
   |
17 |   buildPhase = "dune build --profile=release";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/logic/acgtk/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
