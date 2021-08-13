From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.dropbox: 11.11.0 -> 11.16.0
Date: Fri, 13 Aug 2021 22:58:23 +0000
Message-ID: <133817.c898759461@nixpkgs.nixlore.dev>
In-Reply-To: <133817@nixpkgs.nixlore.dev>
References: <133817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133817#issuecomment-898759461
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133817` at b1a6eebc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- git-annex-remote-dbx
- maestral (python39Packages.maestral)
- maestral-gui
- python38Packages.dropbox
- python38Packages.maestral
- python39Packages.dropbox

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dropbox/default.nix:25:0:
```
   |
25 |     description = "A Python library for Dropbox's HTTP-based Core and Datastore APIs";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dropbox/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 133817` at b1a6eebc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- git-annex-remote-dbx
- maestral (python39Packages.maestral)
- maestral-gui
- python38Packages.dropbox
- python38Packages.maestral
- python39Packages.dropbox

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dropbox/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dropbox/default.nix:25:0:
```
   |
25 |     description = "A Python library for Dropbox's HTTP-based Core and Datastore APIs";
   | ^
```
