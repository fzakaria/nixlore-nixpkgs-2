From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.spacy: 3.0.5 -> 3.0.6
Date: Tue, 18 May 2021 08:23:09 +0000
Message-ID: <123461.c842964890@nixpkgs.nixlore.dev>
In-Reply-To: <123461@nixpkgs.nixlore.dev>
References: <123461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123461#issuecomment-842964890
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123461` at 73f060fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python38Packages.textacy

  1 package skipped due to time constraints:

- tests.trivial

  10 packages built successfully:

- python38Packages.catalogue
- python38Packages.spacy
- python38Packages.spacy-pkuseg
- python38Packages.spacy-transformers
- python38Packages.srsly
- python38Packages.thinc
- python39Packages.catalogue
- python39Packages.spacy-pkuseg
- python39Packages.srsly
- python39Packages.thinc

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/srsly/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pathlib`.
Near pkgs/development/python-modules/srsly/default.nix:9:3:
```
  |
9 | , pathlib
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/catalogue/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 123461` at 73f060fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.thinc

  6 packages built successfully:

- python38Packages.catalogue
- python38Packages.spacy-pkuseg
- python38Packages.srsly
- python39Packages.catalogue
- python39Packages.spacy-pkuseg
- python39Packages.srsly

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/catalogue/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pathlib`.
Near pkgs/development/python-modules/srsly/default.nix:9:3:
```
  |
9 | , pathlib
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/srsly/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
