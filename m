From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.signify: init at 0.3.0
Date: Wed, 24 Feb 2021 10:18:25 +0000
Message-ID: <114054.c784969287@nixpkgs.nixlore.dev>
In-Reply-To: <114054@nixpkgs.nixlore.dev>
References: <114054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114054#issuecomment-784969287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114054` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- python37Packages.certvalidator
- python37Packages.signify
- python38Packages.certvalidator
- python38Packages.signify
- python39Packages.certvalidator
- python39Packages.signify

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.certvalidator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/certvalidator/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
python37Packages.signify:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.certvalidator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/certvalidator/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
python38Packages.signify:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.certvalidator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/certvalidator/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
python39Packages.signify:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
