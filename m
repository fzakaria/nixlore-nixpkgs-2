From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervisor: drop meld3 dependency
Date: Thu, 01 Apr 2021 23:27:32 +0000
Message-ID: <118288.c812230476@nixpkgs.nixlore.dev>
In-Reply-To: <118288@nixpkgs.nixlore.dev>
References: <118288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118288#issuecomment-812230476
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118288` at 07779948 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.supervisor
- python39Packages.supervisor

  2 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/supervisor/default.nix:20:3:
```
   |
20 |   checkPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/supervisor/default.nix:1:36:
```
  |
1 | { stdenv, lib, buildPythonPackage, isPy3k, fetchPypi
  |                                    ^
```
--------

Result of `nixpkgs-review pr 118288` at 07779948 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.supervisor
- python39Packages.supervisor

  2 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/supervisor/default.nix:20:3:
```
   |
20 |   checkPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/supervisor/default.nix:1:36:
```
  |
1 | { stdenv, lib, buildPythonPackage, isPy3k, fetchPypi
  |                                    ^
```
