From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maestral-gui: 1.3.1 -> 1.4.2
Date: Wed, 17 Feb 2021 22:49:13 +0000
Message-ID: <113211.c780905927@nixpkgs.nixlore.dev>
In-Reply-To: <113211@nixpkgs.nixlore.dev>
References: <113211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113211#issuecomment-780905927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113211` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

92 packages built:

- archivy
- aws-sam-cli
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- coconut (python38Packages.coconut)
- datasette (python38Packages.datasette)
- devpi-client
- devpi-server
- hovercraft
- maestral (python38Packages.maestral)
- maestral-gui
- markdown-pp
- octoprint
- pympress
- python37Packages.Nikola
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-ui
- python37Packages.coconut
- python37Packages.cornice
- python37Packages.datasette
- python37Packages.deform
- python37Packages.desktop-notifier
- python37Packages.easywatch
- python37Packages.hupper
- python37Packages.labelbox
- python37Packages.lektor
- python37Packages.maestral
- python37Packages.ndjson
- python37Packages.pypugjs
- python37Packages.pyramid
- python37Packages.pyramid_beaker
- python37Packages.pyramid_chameleon
- python37Packages.pyramid_exclog
- python37Packages.pyramid_hawkauth
- python37Packages.pyramid_jinja2
- python37Packages.pyramid_mako
- python37Packages.pyramid_multiauth
- python37Packages.pytest-watch
- python37Packages.spyder
- python37Packages.staticjinja
- python37Packages.survey
- python37Packages.watchdog
- python37Packages.wrapio
- python38Packages.Nikola
- python38Packages.cornice
- python38Packages.deform
- python38Packages.desktop-notifier
- python38Packages.easywatch
- python38Packages.hupper
- python38Packages.labelbox
- python38Packages.lektor
- python38Packages.ndjson
- python38Packages.pypugjs
- python38Packages.pyramid
- python38Packages.pyramid_beaker
- python38Packages.pyramid_chameleon
- python38Packages.pyramid_exclog
- python38Packages.pyramid_hawkauth
- python38Packages.pyramid_jinja2
- python38Packages.pyramid_mako
- python38Packages.pyramid_multiauth
- python38Packages.pytest-watch
- spyder (python38Packages.spyder)
- staticjinja (python38Packages.staticjinja)
- python38Packages.survey
- python38Packages.watchdog
- python38Packages.wrapio
- python39Packages.Nikola
- python39Packages.coconut
- python39Packages.cornice
- python39Packages.deform
- python39Packages.desktop-notifier
- python39Packages.easywatch
- python39Packages.hupper
- python39Packages.lektor
- python39Packages.pypugjs
- python39Packages.pyramid
- python39Packages.pyramid_beaker
- python39Packages.pyramid_chameleon
- python39Packages.pyramid_exclog
- python39Packages.pyramid_hawkauth
- python39Packages.pyramid_jinja2
- python39Packages.pyramid_mako
- python39Packages.pyramid_multiauth
- python39Packages.pytest-watch
- python39Packages.survey
- python39Packages.watchdog
- python39Packages.wrapio
- streamlit
- topydo

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

buildbot-full:

Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
buildbot-ui:

Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
coconut:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/coconut/default.nix:29:5:
```
   |
29 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/coconut/default.nix:34:5:
```
   |
34 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.buildbot-full:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
python37Packages.buildbot:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/default.nix:101:7:
```
    |
101 |       license = licenses.gpl2;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.buildbot-ui:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
python37Packages.coconut:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/coconut/default.nix:29:5:
```
   |
29 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/coconut/default.nix:34:5:
```
   |
34 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.hupper:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/hupper/default.nix:27:5:
```
   |
27 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.lektor:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.maestral:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.ndjson:

Package is missing a license

Near pkgs/development/python-modules/ndjson/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `wheel`.
Near pkgs/development/python-modules/ndjson/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, wheel, watchdog, flake8
  |                                       ^
```
python37Packages.pypugjs:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.pyramid_beaker:

Package is missing a license

Near pkgs/development/python-modules/pyramid_beaker/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python37Packages.pyramid_hawkauth:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_hawkauth/default.nix:30:5:
```
   |
30 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.pyramid_mako:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_mako/default.nix:25:5:
```
   |
25 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pyramid_multiauth:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_multiauth/default.nix:22:5:
```
   |
22 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.spyder:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.hupper:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/hupper/default.nix:27:5:
```
   |
27 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.lektor:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.ndjson:

Package is missing a license

Near pkgs/development/python-modules/ndjson/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `wheel`.
Near pkgs/development/python-modules/ndjson/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, wheel, watchdog, flake8
  |                                       ^
```
python38Packages.pypugjs:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.pyramid_beaker:

Package is missing a license

Near pkgs/development/python-modules/pyramid_beaker/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python38Packages.pyramid_hawkauth:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_hawkauth/default.nix:30:5:
```
   |
30 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.pyramid_mako:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_mako/default.nix:25:5:
```
   |
25 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pyramid_multiauth:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_multiauth/default.nix:22:5:
```
   |
22 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.coconut:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/coconut/default.nix:29:5:
```
   |
29 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/coconut/default.nix:34:5:
```
   |
34 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python39Packages.hupper:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/hupper/default.nix:27:5:
```
   |
27 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.lektor:

warning: EvalError
Cannot evaluate attribute ‘python39Packages.lektor’ in ‘/home/hotpi/.cache/nixpkgs-review/pr-113211-3/nixpkgs’.

python39Packages.pypugjs:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.pyramid_beaker:

Package is missing a license

Near pkgs/development/python-modules/pyramid_beaker/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python39Packages.pyramid_hawkauth:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_hawkauth/default.nix:30:5:
```
   |
30 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.pyramid_mako:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_mako/default.nix:25:5:
```
   |
25 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pyramid_multiauth:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyramid_multiauth/default.nix:22:5:
```
   |
22 |     maintainers = with maintainers; [];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
