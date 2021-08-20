From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyenchant: 3.2.0 -> 3.2.1
Date: Fri, 20 Aug 2021 15:04:16 +0000
Message-ID: <134732.c902758780@nixpkgs.nixlore.dev>
In-Reply-To: <134732@nixpkgs.nixlore.dev>
References: <134732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134732#issuecomment-902758780
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134732` at c6d62b9f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built successfully:

- apostrophe
- ocrfeeder
- paperwork
- pyspread
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyenchant
- python38Packages.pygtkspellcheck
- python38Packages.skytemple-ssb-debugger
- python38Packages.sopel
- python38Packages.sphinxcontrib-spelling
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyenchant
- python39Packages.pygtkspellcheck
- python39Packages.skytemple-ssb-debugger
- python39Packages.sopel
- python39Packages.sphinxcontrib-spelling
- retext
- skytemple

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/opt/local/lib/' doesn't match anything in file 'enchant/_enchant.py'
Near pkgs/development/python-modules/pyenchant/default.nix:39:0:
```
   |
39 |     description = "pyenchant: Python bindings for the Enchant spellchecker";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyenchant/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyenchant/default.nix:41:5:
```
   |
41 |     license = licenses.lgpl21;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyenchant/default.nix:39:0:
```
   |
39 |     description = "pyenchant: Python bindings for the Enchant spellchecker";
   | ^
```
--------

Result of `nixpkgs-review pr 134732` at c6d62b9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built successfully:

- apostrophe
- mwic
- ocrfeeder
- paperwork
- pyspread
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyenchant
- python38Packages.pygtkspellcheck
- python38Packages.skytemple-ssb-debugger
- python38Packages.sopel
- python38Packages.sphinxcontrib-spelling
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyenchant
- python39Packages.pygtkspellcheck
- python39Packages.skytemple-ssb-debugger
- python39Packages.sopel
- python39Packages.sphinxcontrib-spelling
- retext
- skytemple

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyenchant/default.nix:41:5:
```
   |
41 |     license = licenses.lgpl21;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyenchant/default.nix:39:0:
```
   |
39 |     description = "pyenchant: Python bindings for the Enchant spellchecker";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyenchant/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/opt/local/lib/' doesn't match anything in file 'enchant/_enchant.py'
Near pkgs/development/python-modules/pyenchant/default.nix:39:0:
```
   |
39 |     description = "pyenchant: Python bindings for the Enchant spellchecker";
   | ^
```
