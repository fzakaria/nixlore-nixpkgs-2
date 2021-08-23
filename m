From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.snowflake-connector-python: 2.4.5 -> 2.5.1
Date: Mon, 23 Aug 2021 08:27:52 +0000
Message-ID: <135235.c903553420@nixpkgs.nixlore.dev>
In-Reply-To: <135235@nixpkgs.nixlore.dev>
References: <135235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135235#issuecomment-903553420
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135235` at 2d3da7c4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy

  5 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'chardet>=3.0.2,<4' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/snowflake-connector-python/default.nix:75:0:
```
   |
75 |     description = "Snowflake Connector for Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'certifi<2021.0.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/snowflake-connector-python/default.nix:75:0:
```
   |
75 |     description = "Snowflake Connector for Python";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'idna>=2.5,<3' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/snowflake-connector-python/default.nix:75:0:
```
   |
75 |     description = "Snowflake Connector for Python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:74:3:
```
   |
74 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/snowflake-connector-python/default.nix:13:3:
```
   |
13 | , isPy3k
   |   ^
```
