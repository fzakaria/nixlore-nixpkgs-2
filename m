From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodbus: 2.4.0 -> 2.5.1
Date: Thu, 01 Apr 2021 09:19:23 +0000
Message-ID: <118210.c811776083@nixpkgs.nixlore.dev>
In-Reply-To: <118210@nixpkgs.nixlore.dev>
References: <118210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118210#issuecomment-811776083
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118210` at f29f7049 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- expliot <https://gist.github.com/9c11bb97a23fd31e33997209108d8bff>

  3 packages built successfully:

- home-assistant
- python38Packages.pymodbus
- python39Packages.pymodbus

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pyserial-asyncio-0.5
- python3.9-tornado-6.1

Near pkgs/development/python-modules/pymodbus/default.nix:34:3:
```
   |
34 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pymodbus/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pymodbus/default.nix:9:3:
```
  |
9 | , pythonOlder
  |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pyserial-asyncio-0.5
- python3.8-tornado-6.1

Near pkgs/development/python-modules/pymodbus/default.nix:34:3:
```
   |
34 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pymodbus/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118210` at f29f7049 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- expliot <https://gist.github.com/6fc51cb7b423046c2307e4f81980856d>

  3 packages built successfully:

- home-assistant
- python38Packages.pymodbus
- python39Packages.pymodbus

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pyserial-asyncio-0.5
- python3.9-tornado-6.1

Near pkgs/development/python-modules/pymodbus/default.nix:34:3:
```
   |
34 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pymodbus/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pymodbus/default.nix:9:3:
```
  |
9 | , pythonOlder
  |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pyserial-asyncio-0.5
- python3.8-tornado-6.1

Near pkgs/development/python-modules/pymodbus/default.nix:34:3:
```
   |
34 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pymodbus/default.nix:28:3:
```
   |
28 |   propagatedBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
