From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.SQLAlchemy: 1.4.16 -> 1.4.18
Date: Mon, 31 May 2021 02:22:45 +0000
Message-ID: <125018.c851122671@nixpkgs.nixlore.dev>
In-Reply-To: <125018@nixpkgs.nixlore.dev>
References: <125018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125018#issuecomment-851122671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125018` at 21db222b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- ocropus
- odpdown
- opentsdb
- pig
- rainbowstream
- spark

  2 packages failed to build:

- python38Packages.sqlsoup <https://gist.github.com/c93e63f179c9d508132e21c84c04c5c0>
- python39Packages.sqlsoup <https://gist.github.com/d1b6d6089a2a88ee7e1cd6d55b4d631c>

  1370 packages skipped due to time constraints:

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

  20 packages built successfully:

- python38Packages.aiocontextvars
- python38Packages.alembic
- python38Packages.factory_boy
- python38Packages.flask_sqlalchemy
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-cloud-testutils
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.oauth2client
- python38Packages.pytest-randomly
- python38Packages.sqlalchemy
- python38Packages.sqlalchemy-i18n
- python38Packages.sqlalchemy-utils
- python38Packages.telethon-session-sqlalchemy
- python39Packages.aiocontextvars
- python39Packages.alembic
- python39Packages.sqlalchemy
- python39Packages.sqlalchemy-i18n
- python39Packages.sqlalchemy-utils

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
