From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edit: 20160425 -> 20180228 and fix darwin build
Date: Tue, 02 Mar 2021 15:47:16 +0000
Message-ID: <114857.c789005371@nixpkgs.nixlore.dev>
In-Reply-To: <114857@nixpkgs.nixlore.dev>
References: <114857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114857#issuecomment-789005371
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114857` at 6b3869d0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cwebbin <https://gist.github.com/c0f2ddcff083e0879ef69e027f2d89b0>
- edit <https://gist.github.com/02c480fd7398bdaee561d1d08dc69d88>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/cwebbin/default.nix:41:3:
```
   |
41 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/edit/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/cwebbin/default.nix:47:3:
```
   |
47 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114857` at 6b3869d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cwebbin <https://gist.github.com/ceb6d99d5bcc7e15fccb83476e25087d>
- edit <https://gist.github.com/673ca6aac43bc35310c901496e25aa9d>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/cwebbin/default.nix:41:3:
```
   |
41 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/edit/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/cwebbin/default.nix:47:3:
```
   |
47 |   installPhase = ''
   |   ^
```
