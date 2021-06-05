From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pglast: 1.17 -> 3.0
Date: Sat, 05 Jun 2021 05:22:53 +0000
Message-ID: <125755.c855186303@nixpkgs.nixlore.dev>
In-Reply-To: <125755@nixpkgs.nixlore.dev>
References: <125755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125755#issuecomment-855186303
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125755` at 6f60530f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 125755` at 6f60530f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
