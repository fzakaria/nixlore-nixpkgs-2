From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pglast: 3.0 -> 3.3
Date: Mon, 26 Jul 2021 09:05:54 +0000
Message-ID: <131491.c886519223@nixpkgs.nixlore.dev>
In-Reply-To: <131491@nixpkgs.nixlore.dev>
References: <131491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131491#issuecomment-886519223
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131491` at 07c3231e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pglast
- python39Packages.pglast

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pglast/default.nix:31:3:
```
   |
31 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 131491` at 07c3231e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pglast
- python39Packages.pglast

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pglast/default.nix:31:3:
```
   |
31 |   checkPhase = ''
   |   ^
```
