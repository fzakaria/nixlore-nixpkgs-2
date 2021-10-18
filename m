From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.auth0-python: 3.18.0 -> 3.19.0
Date: Mon, 18 Oct 2021 17:14:10 +0000
Message-ID: <142103.c945987724@nixpkgs.nixlore.dev>
In-Reply-To: <142103@nixpkgs.nixlore.dev>
References: <142103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142103#issuecomment-945987724
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142103` at 3b460604 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.auth0-python
- python39Packages.auth0-python

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pyjwt-2.1.0

Near pkgs/development/python-modules/auth0-python/default.nix:24:3:
```
   |
24 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/auth0-python/default.nix:19:3:
```
   |
19 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pyjwt-2.1.0

Near pkgs/development/python-modules/auth0-python/default.nix:24:3:
```
   |
24 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/auth0-python/default.nix:19:3:
```
   |
19 |   propagatedBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 142103` at 3b460604 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.auth0-python
- python39Packages.auth0-python

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pyjwt-2.1.0

Near pkgs/development/python-modules/auth0-python/default.nix:24:3:
```
   |
24 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/auth0-python/default.nix:19:3:
```
   |
19 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pyjwt-2.1.0

Near pkgs/development/python-modules/auth0-python/default.nix:24:3:
```
   |
24 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/auth0-python/default.nix:19:3:
```
   |
19 |   propagatedBuildInputs = [
   |   ^
```
