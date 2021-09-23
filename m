From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pysdl2: 0.9.8 -> 0.9.9
Date: Thu, 23 Sep 2021 05:33:26 +0000
Message-ID: <139086.c925517886@nixpkgs.nixlore.dev>
In-Reply-To: <139086@nixpkgs.nixlore.dev>
References: <139086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139086#issuecomment-925517886
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139086` at fff6978a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.pysdl2
- python38Packages.pytmx
- python39Packages.pysdl2
- python39Packages.pytmx
- tauon

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pysdl2/default.nix:35:0:
```
   |
35 |     description = "A wrapper around the SDL2 library and as such similar to the discontinued PySDL project";
   | ^
```
--------

Result of `nixpkgs-review pr 139086` at fff6978a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.pysdl2
- python38Packages.pytmx
- python39Packages.pysdl2
- python39Packages.pytmx
- tauon

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pysdl2/default.nix:35:0:
```
   |
35 |     description = "A wrapper around the SDL2 library and as such similar to the discontinued PySDL project";
   | ^
```
