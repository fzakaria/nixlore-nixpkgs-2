From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtstyleplugin-kvantum-qt4: 0.16.0 -> 0.20.1
Date: Wed, 18 Aug 2021 01:30:17 +0000
Message-ID: <134486.c900743887@nixpkgs.nixlore.dev>
In-Reply-To: <134486@nixpkgs.nixlore.dev>
References: <134486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134486#issuecomment-900743887
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134486` at af88a80e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qtstyleplugin-kvantum-qt4

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/libraries/qtstyleplugin-kvantum-qt4/default.nix:19:3:
```
   |
19 |   buildPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qtstyleplugin-kvantum-qt4/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/qtstyleplugin-kvantum-qt4/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 134486` at af88a80e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qtstyleplugin-kvantum-qt4
