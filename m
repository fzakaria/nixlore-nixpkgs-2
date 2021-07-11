From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devtools: init at 0.6.1
Date: Sun, 11 Jul 2021 00:09:26 +0000
Message-ID: <129898.c877719985@nixpkgs.nixlore.dev>
In-Reply-To: <129898@nixpkgs.nixlore.dev>
References: <129898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129898#issuecomment-877719985
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129898` at af7edae9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.devtools
- python39Packages.devtools

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/devtools/default.nix:13:0:
```
   |
13 |     description = "Python's missing debug print command and other development tools";
   | ^
```
--------

Result of `nixpkgs-review pr 129898` at af7edae9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.devtools
- python39Packages.devtools

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/devtools/default.nix:13:0:
```
   |
13 |     description = "Python's missing debug print command and other development tools";
   | ^
```
