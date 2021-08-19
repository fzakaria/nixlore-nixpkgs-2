From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlykey-cli: 1.2.2 -> 1.2.5
Date: Thu, 19 Aug 2021 11:54:54 +0000
Message-ID: <134755.c901852393@nixpkgs.nixlore.dev>
In-Reply-To: <134755@nixpkgs.nixlore.dev>
References: <134755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134755#issuecomment-901852393
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134755` at 55c4b796 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- onlykey-cli
- python38Packages.onlykey-solo-python
- python39Packages.onlykey-solo-python

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/onlykey-solo-python/default.nix:29:0:
```
   |
29 |     description = "Python library for OnlyKey with Solo FIDO2";
   | ^
```
--------

Result of `nixpkgs-review pr 134755` at 55c4b796 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- onlykey-cli
- python38Packages.onlykey-solo-python
- python39Packages.onlykey-solo-python

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/onlykey-solo-python/default.nix:29:0:
```
   |
29 |     description = "Python library for OnlyKey with Solo FIDO2";
   | ^
```
