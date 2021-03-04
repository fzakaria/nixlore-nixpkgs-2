From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Thu, 04 Mar 2021 20:20:08 +0000
Message-ID: <115121.c790912722@nixpkgs.nixlore.dev>
In-Reply-To: <115121@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#issuecomment-790912722
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115121` at 65ee58f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- ardour <https://gist.github.com/efb57778702300352d6b55b43bce3863>
- harvid <https://gist.github.com/2e0abb1a731336abc51fb00b5a4c2f33>
- xjadeo <https://gist.github.com/1d4b9d61ccc3663508d4cdd6c376a512>

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/video/xjadeo/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/video/harvid/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/ardour/default.nix:189:5:
```
    |
189 |     license = licenses.gpl2;
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/harvid/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/xjadeo/default.nix:42:5:
```
   |
42 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 115121` at 65ee58f1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- ardour <https://gist.github.com/886dc46ebdf919a7a83223b01747b7d0>
- harvid <https://gist.github.com/c3b75fce9a71b19328d13890dc29c778>
- xjadeo <https://gist.github.com/e08bffa690e0f88d41731f74d906bc3d>

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/video/xjadeo/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/video/harvid/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/ardour/default.nix:189:5:
```
    |
189 |     license = licenses.gpl2;
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/harvid/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/xjadeo/default.nix:42:5:
```
   |
42 |     license = licenses.gpl2;
   |     ^
```
