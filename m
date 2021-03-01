From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.python-awair: 0.2.1 -> 0.2.2
Date: Mon, 01 Mar 2021 16:39:34 +0000
Message-ID: <114579.c788092568@nixpkgs.nixlore.dev>
In-Reply-To: <114579@nixpkgs.nixlore.dev>
References: <114579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114579#issuecomment-788092568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114579` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python39Packages.qiskit: log was empty
- python39Packages.qiskit-ibmq-provider: plain log <https://termbin.com/soiu>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/b3eccfabe657984c889bbd8a965e2b98/raw/index.html>

57 packages built:

- azure-cli
- buku
- http-prompt
- httpie
- lexicon
- nvchecker (python38Packages.nvchecker)
- papis (python38Packages.papis)
- python37Packages.duecredit
- python37Packages.flask-limiter
- python37Packages.habanero
- python37Packages.httpbin
- python37Packages.johnnycanencrypt
- python37Packages.knack
- python37Packages.nvchecker
- python37Packages.papis
- python37Packages.pubnub
- python37Packages.pubnubsub-handler
- python37Packages.pymemcache
- python37Packages.pytest-httpbin
- python37Packages.pytest-vcr
- python37Packages.python-awair
- python37Packages.qiskit
- python37Packages.qiskit-ibmq-provider
- python37Packages.tumpa
- python37Packages.vcrpy
- python38Packages.duecredit
- python38Packages.flask-limiter
- python38Packages.habanero
- python38Packages.httpbin
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pymemcache
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.tumpa
- python38Packages.vcrpy
- python39Packages.duecredit
- python39Packages.flask-limiter
- python39Packages.habanero
- python39Packages.httpbin
- python39Packages.johnnycanencrypt
- python39Packages.knack
- python39Packages.nvchecker
- python39Packages.papis
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.pymemcache
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-awair
- python39Packages.tumpa
- python39Packages.vcrpy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

buku:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '@pytest.mark.slowtest' doesn't match anything in file 'tests/test_bukuDb.py'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '@pytest.mark.slowtest' doesn't match anything in file 'tests/test_bukuDb.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

papis:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/papis/default.nix:6:23:
```
  |
6 | , python-doi, isPy3k, pythonOlder, pytestcov
  |                       ^
```
python37Packages.flask-limiter:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:58:3:
```
   |
58 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.httpbin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/httpbin/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/httpbin/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
python37Packages.johnnycanencrypt:

warning: unused-argument
Unused argument: `maturin`.
Near pkgs/development/python-modules/johnnycanencrypt/default.nix:8:3:
```
  |
8 | , maturin
  |   ^
```
python37Packages.knack:

warning: unused-argument
Unused argument: `knack`.
Near pkgs/development/python-modules/knack/default.nix:7:3:
```
  |
7 | , knack
  |   ^
```
python37Packages.papis:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/papis/default.nix:63:5:
```
   |
63 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/papis/default.nix:6:23:
```
  |
6 | , python-doi, isPy3k, pythonOlder, pytestcov
  |                       ^
```
python37Packages.pubnub:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:25:3:
```
   |
25 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python37Packages.pytest-httpbin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pytest-httpbin/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pytest-vcr:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pytest-vcr/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
python37Packages.tumpa:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.vcrpy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/vcrpy/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.flask-limiter:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:58:3:
```
   |
58 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.httpbin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/httpbin/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/httpbin/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
python38Packages.johnnycanencrypt:

warning: unused-argument
Unused argument: `maturin`.
Near pkgs/development/python-modules/johnnycanencrypt/default.nix:8:3:
```
  |
8 | , maturin
  |   ^
```
python38Packages.knack:

warning: unused-argument
Unused argument: `knack`.
Near pkgs/development/python-modules/knack/default.nix:7:3:
```
  |
7 | , knack
  |   ^
```
python38Packages.pubnub:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:25:3:
```
   |
25 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.pytest-httpbin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pytest-httpbin/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pytest-vcr:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pytest-vcr/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
python38Packages.tumpa:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.vcrpy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/vcrpy/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.flask-limiter:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:58:3:
```
   |
58 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.httpbin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/httpbin/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/httpbin/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
python39Packages.johnnycanencrypt:

warning: unused-argument
Unused argument: `maturin`.
Near pkgs/development/python-modules/johnnycanencrypt/default.nix:8:3:
```
  |
8 | , maturin
  |   ^
```
python39Packages.knack:

warning: unused-argument
Unused argument: `knack`.
Near pkgs/development/python-modules/knack/default.nix:7:3:
```
  |
7 | , knack
  |   ^
```
python39Packages.papis:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/papis/default.nix:63:5:
```
   |
63 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/papis/default.nix:6:23:
```
  |
6 | , python-doi, isPy3k, pythonOlder, pytestcov
  |                       ^
```
python39Packages.pubnub:

warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:25:3:
```
   |
25 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.pytest-httpbin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pytest-httpbin/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.pytest-vcr:

warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pytest-vcr/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
python39Packages.tumpa:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.vcrpy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/vcrpy/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
