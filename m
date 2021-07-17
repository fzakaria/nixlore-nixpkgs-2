From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pythran: 0.9.8post3 -> 0.9.12
Date: Sat, 17 Jul 2021 17:17:43 +0000
Message-ID: <130464.c881929798@nixpkgs.nixlore.dev>
In-Reply-To: <130464@nixpkgs.nixlore.dev>
References: <130464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130464#issuecomment-881929798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130464` at 4dc94726 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.tensorflowWithCuda
- python39Packages.tensorflowWithCuda

  25 packages skipped due to time constraints:

- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.scikit-tda
- ...

  6 packages built successfully:

- python38Packages.beniget
- python38Packages.gast
- python38Packages.pythran
- python39Packages.beniget
- python39Packages.gast
- python39Packages.pythran

  6 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/beniget/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-numpy-1.20.3

Near pkgs/development/python-modules/pythran/default.nix:63:3:
```
   |
63 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pythran/default.nix:44:3:
```
   |
44 |   propagatedBuildInputs = [
   |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/pythran/default.nix:77:16:
```
   |
77 |     homepage = https://github.com/serge-sans-paille/pythran;
   |                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pythran/default.nix:34:5:
```
   |
34 |     (substituteAll {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pythran/default.nix:75:3:
```
   |
75 |   meta = {
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-numpy-1.20.3

Near pkgs/development/python-modules/pythran/default.nix:63:3:
```
   |
63 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pythran/default.nix:44:3:
```
   |
44 |   propagatedBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 130464` at 1d505e49 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pythran
- python39Packages.pythran

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-numpy-1.20.3

Near pkgs/development/python-modules/pythran/default.nix:64:3:
```
   |
64 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pythran/default.nix:45:3:
```
   |
45 |   propagatedBuildInputs = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pythran/default.nix:76:3:
```
   |
76 |   meta = {
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-numpy-1.20.3

Near pkgs/development/python-modules/pythran/default.nix:64:3:
```
   |
64 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pythran/default.nix:45:3:
```
   |
45 |   propagatedBuildInputs = [
   |   ^
```
