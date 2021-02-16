From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlx: fix cross-compilation
Date: Tue, 16 Feb 2021 10:46:38 +0000
Message-ID: <113291.c779753984@nixpkgs.nixlore.dev>
In-Reply-To: <113291@nixpkgs.nixlore.dev>
References: <113291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113291#issuecomment-779753984
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113291` at 2877a5c7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dlx <https://gist.github.com/9bb08606acd30f6ff418c90902c84fe3>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/emulators/dlx/default.nix:25:3:
```
   |
25 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/emulators/dlx/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/dlx/default.nix:28:5:
```
   |
28 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 113291` at 2877a5c7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dlx <https://gist.github.com/e98e37f9c9b396d891891ebc296460ee>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/emulators/dlx/default.nix:25:3:
```
   |
25 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/emulators/dlx/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/dlx/default.nix:28:5:
```
   |
28 |     license = lib.licenses.gpl2;
   |     ^
```
