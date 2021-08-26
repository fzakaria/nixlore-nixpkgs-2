From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pglast: 3.3 -> 3.4
Date: Thu, 26 Aug 2021 14:19:18 +0000
Message-ID: <135745.c906455965@nixpkgs.nixlore.dev>
In-Reply-To: <135745@nixpkgs.nixlore.dev>
References: <135745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135745#issuecomment-906455965
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135745` at df07d4e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pglast
- python39Packages.pglast

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pglast/default.nix:27:3:
```
   |
27 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 135745` at df07d4e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pglast
- python39Packages.pglast

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pglast/default.nix:27:3:
```
   |
27 |   checkPhase = ''
   |   ^
```
