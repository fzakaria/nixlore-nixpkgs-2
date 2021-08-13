From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.aioprocessing: 1.1.0 -> 2.0.0
Date: Fri, 13 Aug 2021 15:40:42 +0000
Message-ID: <133714.c898551358@nixpkgs.nixlore.dev>
In-Reply-To: <133714@nixpkgs.nixlore.dev>
References: <133714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133714#issuecomment-898551358
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133714` at a13b92d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aioprocessing
- python39Packages.aioprocessing

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aioprocessing/default.nix:21:0:
```
   |
21 |     description = "A library that integrates the multiprocessing module with asyncio";
   | ^
```
--------

Result of `nixpkgs-review pr 133714` at a13b92d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.aioprocessing
- python39Packages.aioprocessing

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aioprocessing/default.nix:21:0:
```
   |
21 |     description = "A library that integrates the multiprocessing module with asyncio";
   | ^
```
