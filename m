From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Fri, 19 Feb 2021 15:02:17 +0000
Message-ID: <109841.c782129574@nixpkgs.nixlore.dev>
In-Reply-To: <109841@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#issuecomment-782129574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109841` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

15 packages built:

- python37Packages.flask-seasurf
- python37Packages.flask-sslify
- python37Packages.lima
- python37Packages.python3-saml
- python37Packages.xmlsec
- python38Packages.flask-seasurf
- python38Packages.flask-sslify
- python38Packages.lima
- python38Packages.python3-saml
- python38Packages.xmlsec
- python39Packages.flask-seasurf
- python39Packages.flask-sslify
- python39Packages.lima
- python39Packages.python3-saml
- python39Packages.xmlsec

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.flask-seasurf:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.flask-sslify:

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/flask-sslify/default.nix:1:39:
```
  |
1 | { lib, fetchPypi, buildPythonPackage, pytestCheckHook, flask }:
  |                                       ^
```
python37Packages.python3-saml:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.flask-seasurf:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.flask-sslify:

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/flask-sslify/default.nix:1:39:
```
  |
1 | { lib, fetchPypi, buildPythonPackage, pytestCheckHook, flask }:
  |                                       ^
```
python38Packages.python3-saml:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.flask-seasurf:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.flask-sslify:

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/flask-sslify/default.nix:1:39:
```
  |
1 | { lib, fetchPypi, buildPythonPackage, pytestCheckHook, flask }:
  |                                       ^
```
python39Packages.python3-saml:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
