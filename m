From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pytest-qt: 3.3.0 -> 4.0.2
Date: Thu, 19 Aug 2021 01:20:37 +0000
Message-ID: <134693.c901536114@nixpkgs.nixlore.dev>
In-Reply-To: <134693@nixpkgs.nixlore.dev>
References: <134693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134693#issuecomment-901536114
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134693` at beddf21f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.pytest-qt
- python39Packages.pytest-qt
- vorta

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytest-qt/default.nix:34:0:
```
   |
34 |     description = "pytest support for PyQt and PySide applications";
   | ^
```
--------

Result of `nixpkgs-review pr 134693` at beddf21f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.pytest-qt
- python39Packages.pytest-qt
- vorta

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pytest-qt/default.nix:34:0:
```
   |
34 |     description = "pytest support for PyQt and PySide applications";
   | ^
```
