From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yodl: 4.03.02 -> 4.03.03
Date: Sat, 21 Aug 2021 22:01:06 +0000
Message-ID: <135116.c903181332@nixpkgs.nixlore.dev>
In-Reply-To: <135116@nixpkgs.nixlore.dev>
References: <135116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135116#issuecomment-903181332
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135116` at d7ed8cf0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- bisoncpp
- bobcat
- flexcpp
- yodl

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/yodl/default.nix:48:5:
```
   |
48 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/yodl/default.nix:33:3:
```
   |
33 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/yodl/default.nix:39:3:
```
   |
39 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 135116` at d7ed8cf0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- bisoncpp
- bobcat
- flexcpp
- yodl
