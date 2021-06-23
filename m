From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy: 1.4.18 -> 1.4.19
Date: Wed, 23 Jun 2021 10:19:55 +0000
Message-ID: <127858.c866715893@nixpkgs.nixlore.dev>
In-Reply-To: <127858@nixpkgs.nixlore.dev>
References: <127858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127858#issuecomment-866715893
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127858` at e82d082b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- opentsdb
- pig
- spark

  2 packages failed to build:

- python38Packages.sqlsoup <https://gist.github.com/07f3b99dfe6793fa17ee662cd372376f>
- python39Packages.sqlsoup <https://gist.github.com/100db648994bf7e40002b15a8cab0d2d>

  1401 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- acd-cli
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- amidst
- ...

  12 packages built successfully:

- python38Packages.aiocontextvars
- python38Packages.alembic
- python38Packages.sqlalchemy
- python38Packages.sqlalchemy-i18n
- python38Packages.sqlalchemy-utils
- python38Packages.telethon-session-sqlalchemy
- python39Packages.aiocontextvars
- python39Packages.alembic
- python39Packages.sqlalchemy
- python39Packages.sqlalchemy-i18n
- python39Packages.sqlalchemy-utils
- python39Packages.telethon-session-sqlalchemy

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sqlalchemy/default.nix:47:3:
```
   |
47 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytest_xdist`.
Near pkgs/development/python-modules/sqlalchemy/default.nix:12:3:
```
   |
12 | , pytest_xdist
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
