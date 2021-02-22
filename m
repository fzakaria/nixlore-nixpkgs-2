From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] ammonite_2_xx: 2.3.8 -> git, ammonite_3_00: init at 3.0.0-M3
Date: Mon, 22 Feb 2021 02:23:57 +0000
Message-ID: <113967.c782994341@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967#issuecomment-782994341
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113967` at d2b46ff6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ammonite <https://gist.github.com/92753fdbe5f2430e7490542ad092220d> (ammonite_2_13)
- ammonite_2_12 <https://gist.github.com/89f5dfcb9c7ba9783de4ee0898524f38>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/ammonite/default.nix:63:7:
```
   |
63 |       buildPhase = ''
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/ammonite/default.nix:81:7:
```
   |
81 |       installPhase = ''
   |       ^
```
--------

Result of `nixpkgs-review pr 113967` at d2b46ff6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ammonite <https://gist.github.com/04aee9ddcbd249aee87612afd565f92b> (ammonite_2_13)
- ammonite_2_12 <https://gist.github.com/f4138299c47fca3f0ed52186d2607c38>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/ammonite/default.nix:63:7:
```
   |
63 |       buildPhase = ''
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/ammonite/default.nix:81:7:
```
   |
81 |       installPhase = ''
   |       ^
```
