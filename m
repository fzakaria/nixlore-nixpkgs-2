From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pglast: 3.6 -> 3.7
Date: Wed, 13 Oct 2021 16:56:54 +0000
Message-ID: <141531.c942503259@nixpkgs.nixlore.dev>
In-Reply-To: <141531@nixpkgs.nixlore.dev>
References: <141531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141531#issuecomment-942503259
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141531` at 035d5a6f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 141531` at 035d5a6f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
