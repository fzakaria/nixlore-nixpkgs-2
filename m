From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] remove many unused inputs and some stale substituteInPlace
Date: Tue, 23 Feb 2021 07:43:48 +0000
Message-ID: <113965.c783979786@nixpkgs.nixlore.dev>
In-Reply-To: <113965@nixpkgs.nixlore.dev>
References: <113965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113965#issuecomment-783979786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113965` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- onboard
- picard
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy

11 packages built:

- python37Packages.gmusicapi
- python37Packages.gpsoauth
- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python38Packages.gmusicapi
- python38Packages.gpsoauth
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.gmusicapi
- python39Packages.gpsoauth
- tuijam

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.gmusicapi:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gmusicapi/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.snowflake-connector-python:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.snowflake-sqlalchemy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.gmusicapi:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gmusicapi/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.snowflake-connector-python:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.snowflake-sqlalchemy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.gmusicapi:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gmusicapi/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
