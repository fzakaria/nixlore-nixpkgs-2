From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.inotify-simple: 1.2.1 -> 1.3.5
Date: Tue, 27 Jul 2021 01:54:35 +0000
Message-ID: <131631.c887147523@nixpkgs.nixlore.dev>
In-Reply-To: <131631@nixpkgs.nixlore.dev>
References: <131631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131631#issuecomment-887147523
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131631` at 6a125ca9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- paperless
- python38Packages.inotify-simple
- python39Packages.inotify-simple
- xkeysnail

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/inotify-simple/default.nix:17:0:
```
   |
17 |     description = "A simple Python wrapper around inotify";
   | ^
```
--------

Result of `nixpkgs-review pr 131631` at 6a125ca9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.inotify-simple
- python39Packages.inotify-simple
- xkeysnail

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/inotify-simple/default.nix:17:0:
```
   |
17 |     description = "A simple Python wrapper around inotify";
   | ^
```
