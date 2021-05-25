From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quintom-cursor-theme: init at 2019-10-24
Date: Tue, 25 May 2021 09:59:35 +0000
Message-ID: <124360.c847732089@nixpkgs.nixlore.dev>
In-Reply-To: <124360@nixpkgs.nixlore.dev>
References: <124360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124360#issuecomment-847732089
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124360` at 106c4fa5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quintom-cursor-theme

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/quintom-cursor-theme/default.nix:24:7:
```
   |
24 |       license = with lib.licenses; [ cc-by-sa-40 gpl3 ];
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/quintom-cursor-theme/default.nix:14:5:
```
   |
14 |     installPhase = ''
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/data/icons/quintom-cursor-theme/default.nix:3:5:
```
  |
3 |     name = "${package-name}-${version}";
  |     ^
```
Near pkgs/data/icons/quintom-cursor-theme/default.nix:5:5:
```
  |
5 |     version = "2019-10-24";
  |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/icons/quintom-cursor-theme/default.nix:21:5:
```
   |
21 |     meta = {
   |     ^
```
--------

Result of `nixpkgs-review pr 124360` at 106c4fa5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quintom-cursor-theme

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/quintom-cursor-theme/default.nix:24:7:
```
   |
24 |       license = with lib.licenses; [ cc-by-sa-40 gpl3 ];
   |       ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/data/icons/quintom-cursor-theme/default.nix:3:5:
```
  |
3 |     name = "${package-name}-${version}";
  |     ^
```
Near pkgs/data/icons/quintom-cursor-theme/default.nix:5:5:
```
  |
5 |     version = "2019-10-24";
  |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/quintom-cursor-theme/default.nix:14:5:
```
   |
14 |     installPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/icons/quintom-cursor-theme/default.nix:21:5:
```
   |
21 |     meta = {
   |     ^
```
