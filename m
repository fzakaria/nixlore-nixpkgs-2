From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.line_profiler: 3.3.0 -> 3.3.1
Date: Sat, 25 Sep 2021 04:48:32 +0000
Message-ID: <139379.c927010214@nixpkgs.nixlore.dev>
In-Reply-To: <139379@nixpkgs.nixlore.dev>
References: <139379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139379#issuecomment-927010214
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139379` at 3c3673e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.line_profiler
- python39Packages.line_profiler

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-ipython-7.27.0

Near pkgs/development/python-modules/line_profiler/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/line_profiler/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-ipython-7.27.0

Near pkgs/development/python-modules/line_profiler/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/line_profiler/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 139379` at 3c3673e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.line_profiler
- python39Packages.line_profiler

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-ipython-7.27.0

Near pkgs/development/python-modules/line_profiler/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/line_profiler/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-ipython-7.27.0

Near pkgs/development/python-modules/line_profiler/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/line_profiler/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
