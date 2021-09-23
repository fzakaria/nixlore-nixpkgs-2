From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.auth0-python: 3.17.0 -> 3.18.0
Date: Thu, 23 Sep 2021 19:40:04 +0000
Message-ID: <139215.c926100585@nixpkgs.nixlore.dev>
In-Reply-To: <139215@nixpkgs.nixlore.dev>
References: <139215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139215#issuecomment-926100585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139215` at e1c56ff2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 139215` at e1c56ff2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
