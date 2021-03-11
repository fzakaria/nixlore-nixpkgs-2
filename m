From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.altair: propagate jinja2 as buildInput
Date: Thu, 11 Mar 2021 18:39:41 +0000
Message-ID: <115971.c796956042@nixpkgs.nixlore.dev>
In-Reply-To: <115971@nixpkgs.nixlore.dev>
References: <115971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115971#issuecomment-796956042
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115971` at 868d15be run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.altair <https://gist.github.com/6be9a3c96f59ddd3eff7b6351ad67c97>
- python39Packages.altair <https://gist.github.com/aa87562045e25c8a832a328d91d95ba1>
- streamlit <https://gist.github.com/7648b840369e0c50be9d05de94c479ec>

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Jinja2-2.11.3

Near pkgs/development/python-modules/altair/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/altair/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-Jinja2-2.11.3

Near pkgs/development/python-modules/altair/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/altair/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 115971` at 868d15be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.altair <https://gist.github.com/ccfaf8d113127af3a5e5c18d480d6a70>
- python39Packages.altair <https://gist.github.com/4930f655534050905880aa78be33d89e>
- streamlit <https://gist.github.com/304c54fb005652de6a52437297040769>

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-Jinja2-2.11.3

Near pkgs/development/python-modules/altair/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/altair/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-Jinja2-2.11.3

Near pkgs/development/python-modules/altair/default.nix:39:3:
```
   |
39 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/altair/default.nix:29:3:
```
   |
29 |   propagatedBuildInputs = [
   |   ^
```
