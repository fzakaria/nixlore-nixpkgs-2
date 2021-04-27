From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sanic: 21.3.2 -> 21.3.4; fix tests
Date: Tue, 27 Apr 2021 16:38:46 +0000
Message-ID: <120881.c827749609@nixpkgs.nixlore.dev>
In-Reply-To: <120881@nixpkgs.nixlore.dev>
References: <120881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120881#issuecomment-827749609
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120881` at 5923f77a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.sanic-auth <https://gist.github.com/dcc7b8e6d01dfbb27d9abd1d4ccf577b>
- python39Packages.sanic-auth <https://gist.github.com/f9273d8aa705c9934ca7610f5389695e>

  12 packages built successfully:

- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.pytest-sanic
- python38Packages.sanic
- python38Packages.sanic-routing
- python38Packages.sanic-testing
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.pytest-sanic
- python39Packages.sanic
- python39Packages.sanic-routing
- python39Packages.sanic-testing

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-multidict-5.1.0
- python3.8-uvloop-0.15.2
- python3.8-ujson-4.0.2

Near pkgs/development/python-modules/sanic/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/sanic/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-multidict-5.1.0
- python3.9-uvloop-0.15.2
- python3.9-ujson-4.0.2

Near pkgs/development/python-modules/sanic/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/sanic/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120881` at 049d419a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python39Packages.entrance <https://gist.github.com/2a00567dcc10560600678136752189a1>
- python39Packages.entrance-with-router-features <https://gist.github.com/c0fc644badb7dc625477b175bad1056a>
- python39Packages.sanic <https://gist.github.com/1ec52be9e41c2eee899e3bb7560d8ca7>
- python39Packages.sanic-auth <https://gist.github.com/37db8e33aedb0e5f14445847c18ebfd5>
- python39Packages.sanic-routing <https://gist.github.com/61787ada7b31edf217d05b62e4a8e28e>
- python39Packages.sanic-testing <https://gist.github.com/408187d4714b47dce82a151e5da58d71>

  8 packages built successfully:

- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.pytest-sanic
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-routing
- python38Packages.sanic-testing
- python39Packages.pytest-sanic

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-sanic-testing-0.3.1

Near pkgs/development/python-modules/sanic/default.nix:33:3:
```
   |
33 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/sanic/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-sanic-testing-0.3.1

Near pkgs/development/python-modules/sanic/default.nix:33:3:
```
   |
33 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/sanic/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
