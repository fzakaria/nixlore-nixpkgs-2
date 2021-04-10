From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Sat, 10 Apr 2021 17:53:09 +0000
Message-ID: <119058.c817178404@nixpkgs.nixlore.dev>
In-Reply-To: <119058@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#issuecomment-817178404
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119058` at 76adb53a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kime

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/inputmethods/kime/default.nix:60:3:
```
   |
60 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/kime/default.nix:110:5:
```
    |
110 |     license = licenses.gpl3;
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/inputmethods/kime/default.nix:56:3:
```
   |
56 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/inputmethods/kime/default.nix:45:3:
```
   |
45 |   buildPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 119058` at 76adb53a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kime
