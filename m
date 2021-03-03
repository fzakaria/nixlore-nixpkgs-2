From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.datadog: fix tests
Date: Wed, 03 Mar 2021 03:46:06 +0000
Message-ID: <114907.c789405771@nixpkgs.nixlore.dev>
In-Reply-To: <114907@nixpkgs.nixlore.dev>
References: <114907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114907#issuecomment-789405771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114907` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- python37Packages.gradient: log was empty
- python38Packages.gradient: log was empty

6 packages built:

- python37Packages.datadog
- python37Packages.gradient_statsd
- python38Packages.datadog
- python38Packages.gradient_statsd
- python39Packages.datadog
- python39Packages.gradient_statsd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.datadog:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datadog/default.nix:56:3:
```
   |
56 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.gradient:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.gradient_statsd:

warning: unused-argument
Unused argument: `boto3`.
Near pkgs/development/python-modules/gradient_statsd/default.nix:2:3:
```
  |
2 | , boto3, requests, datadog, configparser, python
  |   ^
```
python38Packages.datadog:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datadog/default.nix:56:3:
```
   |
56 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.gradient:

warning: python-include-tests
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gradient_statsd:

warning: unused-argument
Unused argument: `boto3`.
Near pkgs/development/python-modules/gradient_statsd/default.nix:2:3:
```
  |
2 | , boto3, requests, datadog, configparser, python
  |   ^
```
python39Packages.datadog:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datadog/default.nix:56:3:
```
   |
56 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.gradient_statsd:

warning: unused-argument
Unused argument: `boto3`.
Near pkgs/development/python-modules/gradient_statsd/default.nix:2:3:
```
  |
2 | , boto3, requests, datadog, configparser, python
  |   ^
```
