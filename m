From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc-select: init at 0.2.1
Date: Thu, 29 Jul 2021 18:06:17 +0000
Message-ID: <131943.c889351861@nixpkgs.nixlore.dev>
In-Reply-To: <131943@nixpkgs.nixlore.dev>
References: <131943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131943#issuecomment-889351861
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131943` at 83c3f03d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.solc-select
- solc-select (python39Packages.solc-select)

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/solc-select/default.nix:19:0:
```
   |
19 |     description = "Manage and switch between Solidity compiler versions";
   | ^
```
--------

Result of `nixpkgs-review pr 131943` at 83c3f03d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.solc-select
- solc-select (python39Packages.solc-select)

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/solc-select/default.nix:19:0:
```
   |
19 |     description = "Manage and switch between Solidity compiler versions";
   | ^
```
