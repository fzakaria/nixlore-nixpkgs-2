From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Fri, 11 Jun 2021 09:08:11 +0000
Message-ID: <126569.c859409566@nixpkgs.nixlore.dev>
In-Reply-To: <126569@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#issuecomment-859409566
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126569` at 3571fb2d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- flowblade
- mlt
- python38Packages.mlt-bindings
- python39Packages.mlt-bindings

  6 suggestions:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/python-modules/mlt-bindings/default.nix:1:8:
```
  |
1 | { lib, pkgs, mlt, python, buildPythonPackage, pythonOlder }:
  |        ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/video/flowblade/default.nix:45:5:
```
   |
45 |     license = licenses.gpl3;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/mlt/default.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/mlt/default.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mlt/default.nix:75:5:
```
   |
75 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mlt-bindings/default.nix:18:5:
```
   |
18 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126569` at 3571fb2d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- flowblade
- mlt
- python38Packages.mlt-bindings
- python39Packages.mlt-bindings

  2 suggestions:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/python-modules/mlt-bindings/default.nix:1:8:
```
  |
1 | { lib, pkgs, mlt, python, buildPythonPackage, pythonOlder }:
  |        ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mlt-bindings/default.nix:18:5:
```
   |
18 |     license = licenses.gpl3;
   |     ^
```
