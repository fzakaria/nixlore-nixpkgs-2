From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dblatex: 0.3.11 -> 0.3.12
Date: Wed, 03 Mar 2021 12:01:01 +0000
Message-ID: <114943.c789664487@nixpkgs.nixlore.dev>
In-Reply-To: <114943@nixpkgs.nixlore.dev>
References: <114943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114943#issuecomment-789664487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114943` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- btrbk
- frescobaldi
- lilypond-unstable
- udiskie

  2 packages failed to build and are new build failures:

- ccache: plain log <https://termbin.com/hb7n>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/7af2697afde3cda33ec1c77777c42318/raw/index.html>
- ccacheStdenv: log was empty

7 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- dblatex
- dblatexFull
- lilypond
- lilypond-with-fonts
- rep

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

asciidoc-full-with-plugins:

warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:162:3:
```
    |
162 |   patchPhase = with lib; ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

asciidoc-full:

warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/typesetting/asciidoc/default.nix:162:3:
```
    |
162 |   patchPhase = with lib; ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md

dblatex:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/typesetting/tex/dblatex/default.nix:67:3:
```
   |
67 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

dblatexFull:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/typesetting/tex/dblatex/default.nix:67:3:
```
   |
67 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

lilypond:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/lilypond/default.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
