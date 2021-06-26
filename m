From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pydantic: add patch for CVE-2021-29510
Date: Sat, 26 Jun 2021 16:22:35 +0000
Message-ID: <128195.c869025710@nixpkgs.nixlore.dev>
In-Reply-To: <128195@nixpkgs.nixlore.dev>
References: <128195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128195#issuecomment-869025710
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128195` at 051b1435 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python37Packages.fastapi
- python37Packages.hypothesis-auto
- python37Packages.pydantic
- python38Packages.fastapi
- python38Packages.hypothesis-auto
- python38Packages.pydantic

  2 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/pydantic/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pydantic/default.nix:46:3:
```
   |
46 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 128195` at 051b1435 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python37Packages.fastapi
- python37Packages.hypothesis-auto
- python37Packages.pydantic
- python38Packages.fastapi
- python38Packages.hypothesis-auto
- python38Packages.pydantic

  2 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pydantic/default.nix:46:3:
```
   |
46 |   checkPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/pydantic/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
