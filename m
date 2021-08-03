From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deemix: init at 3.4.1
Date: Tue, 03 Aug 2021 21:04:39 +0000
Message-ID: <132580.c892165258@nixpkgs.nixlore.dev>
In-Reply-To: <132580@nixpkgs.nixlore.dev>
References: <132580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132580#issuecomment-892165258
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132580` at c2de5980 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.deemix
- python38Packages.deezer-py
- python39Packages.deemix
- python39Packages.deezer-py

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/deezer-py/default.nix:25:0:
```
   |
25 |     description = "A wrapper for all Deezer's APIs";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/deemix/default.nix:37:0:
```
   |
37 |     description = "Deezer downloader built from the ashes of Deezloader Remix";
   | ^
```
--------

Result of `nixpkgs-review pr 132580` at c2de5980 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.deemix
- python38Packages.deezer-py
- python39Packages.deemix
- python39Packages.deezer-py

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/deemix/default.nix:37:0:
```
   |
37 |     description = "Deezer downloader built from the ashes of Deezloader Remix";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/deezer-py/default.nix:25:0:
```
   |
25 |     description = "A wrapper for all Deezer's APIs";
   | ^
```
