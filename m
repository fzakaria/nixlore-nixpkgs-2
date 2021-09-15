From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.sphinx_rtd_theme: 0.5.2 -> 1.0.0
Date: Wed, 15 Sep 2021 00:40:04 +0000
Message-ID: <137864.c919609136@nixpkgs.nixlore.dev>
In-Reply-To: <137864@nixpkgs.nixlore.dev>
References: <137864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137864#issuecomment-919609136
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137864` at 54efe7cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- exaile
- python38Packages.imantics
- python38Packages.sphinx_rtd_theme
- python38Packages.vyper
- python39Packages.imantics
- python39Packages.sphinx_rtd_theme
- vyper (python39Packages.vyper)
- tahoe-lafs

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinx_rtd_theme/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'docutils<0.17' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/sphinx_rtd_theme/default.nix:40:0:
```
   |
40 |     description = "ReadTheDocs.org theme for Sphinx";
   | ^
```
--------

Result of `nixpkgs-review pr 137864` at 54efe7cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- exaile
- python38Packages.imantics
- python38Packages.sphinx_rtd_theme
- python38Packages.vyper
- python39Packages.imantics
- python39Packages.sphinx_rtd_theme
- vyper (python39Packages.vyper)
- tahoe-lafs

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'docutils<0.17' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/sphinx_rtd_theme/default.nix:40:0:
```
   |
40 |     description = "ReadTheDocs.org theme for Sphinx";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinx_rtd_theme/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
