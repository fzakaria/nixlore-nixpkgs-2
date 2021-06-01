From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataset: init at 1.5.2
Date: Tue, 01 Jun 2021 00:56:53 +0000
Message-ID: <125144.c851735082@nixpkgs.nixlore.dev>
In-Reply-To: <125144@nixpkgs.nixlore.dev>
References: <125144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125144#issuecomment-851735082
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125144` at 98e7abba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.dataset
- python39Packages.dataset

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dataset/default.nix:25:0:
```
   |
25 |     description = "Toolkit for Python-based database access";
   | ^
```
--------

Result of `nixpkgs-review pr 125144` at 98e7abba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.dataset
- python39Packages.dataset

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dataset/default.nix:25:0:
```
   |
25 |     description = "Toolkit for Python-based database access";
   | ^
```
