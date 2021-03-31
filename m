From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyhaversion: 20.12.1 -> 21.3.0
Date: Wed, 31 Mar 2021 18:54:04 +0000
Message-ID: <118160.c811343355@nixpkgs.nixlore.dev>
In-Reply-To: <118160@nixpkgs.nixlore.dev>
References: <118160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118160#issuecomment-811343355
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118160` at b41c87d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyhaversion
- python39Packages.pyhaversion

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-awesomeversion-21.2.3

Near pkgs/development/python-modules/pyhaversion/default.nix:33:3:
```
   |
33 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pyhaversion/default.nix:27:3:
```
   |
27 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-awesomeversion-21.2.3

Near pkgs/development/python-modules/pyhaversion/default.nix:33:3:
```
   |
33 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pyhaversion/default.nix:27:3:
```
   |
27 |   propagatedBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 118160` at 527f088f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyhaversion
- python39Packages.pyhaversion
