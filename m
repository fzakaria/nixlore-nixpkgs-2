From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Wed, 17 Feb 2021 15:37:03 +0000
Message-ID: <113405.c780640760@nixpkgs.nixlore.dev>
In-Reply-To: <113405@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#issuecomment-780640760
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113405` at 475eafff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- gambit <https://gist.github.com/2b3ed63da94edc37187bd1a2e38b1f48>
- gambit-unstable <https://gist.github.com/2f29b350475653de578024838dd3011c>
- gerbil <https://gist.github.com/c7fbfddb1e7554f02ff0a18ab20d93b9>
- gerbil-unstable <https://gist.github.com/a3da3b4042a90e58b434d1b7894aa293>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/gambit/build.nix:85:3:
```
   |
85 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/gambit/build.nix:65:3:
```
   |
65 |   configurePhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113405` at 475eafff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gambit-unstable <https://gist.github.com/f71a18ff9bf69ace2a643120f71acff9>
- gerbil <https://gist.github.com/60e80dfc9b90226bc7d7c307b01be6a2>
- gerbil-unstable <https://gist.github.com/232707400085f247f8279b12de54a2e9>

  1 package built:

- gambit <https://gist.github.com/b5c51077a87bf6869c248026c828552f>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/gambit/build.nix:85:3:
```
   |
85 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/compilers/gambit/build.nix:65:3:
```
   |
65 |   configurePhase = ''
   |   ^
```
