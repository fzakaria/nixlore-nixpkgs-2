From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter2: 5.70 -> 5.90
Date: Thu, 18 Feb 2021 17:23:21 +0000
Message-ID: <113615.c781505949@nixpkgs.nixlore.dev>
In-Reply-To: <113615@nixpkgs.nixlore.dev>
References: <113615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113615#issuecomment-781505949
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113615` at dddb27bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cnijfilter2 <https://gist.github.com/ba164c12db4495d5869842130f8666ca>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/cups/drivers/cnijfilter2/default.nix:25:3:
```
   |
25 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/cups/drivers/cnijfilter2/default.nix:81:3:
```
   |
81 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113615` at dddb27bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cnijfilter2 <https://gist.github.com/5fed38a0f190ec4752efcbe60cbbd26e>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/cups/drivers/cnijfilter2/default.nix:25:3:
```
   |
25 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/cups/drivers/cnijfilter2/default.nix:81:3:
```
   |
81 |   installPhase = ''
   |   ^
```
