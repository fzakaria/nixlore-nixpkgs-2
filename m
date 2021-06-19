From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] use sqlalchemy 1.3.x for mautrix-telegram
Date: Sat, 19 Jun 2021 22:54:35 +0000
Message-ID: <127486.c864473293@nixpkgs.nixlore.dev>
In-Reply-To: <127486@nixpkgs.nixlore.dev>
References: <127486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127486#issuecomment-864473293
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127486` at 06e3c6b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  1 package failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/b3ffd8e0264f4297fdd245b6deac05b8>

  1283 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- amidst
- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ...

  127 packages built successfully:

- acd-cli
- anki
- ankisyncd
- clevercsv (python38Packages.clevercsv)
- cum
- graph-cli
- jre8
- liberation_ttf (liberation_ttf_v2)
- mailman
- mautrix-telegram
- python38Packages.APScheduler
- python38Packages.ColanderAlchemy
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.aiocontextvars
- python38Packages.aioinflux
- python38Packages.alembic
- python38Packages.apptools
- python38Packages.azure-core
- python38Packages.azure-storage-blob
- python38Packages.bkcharts
- python38Packages.celery
- python38Packages.dask
- python38Packages.databases
- python38Packages.factory_boy
- python38Packages.flametree
- python38Packages.flammkuchen
- python38Packages.flask_sqlalchemy
- python38Packages.fonttools
- python38Packages.geoalchemy2
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-core
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-testutils
- python38Packages.google-resumable-media
- python38Packages.gtts
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.huggingface-hub
- python38Packages.influxdb
- python38Packages.kombu
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python38Packages.marshmallow-sqlalchemy
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.monty
- python38Packages.msrest
- python38Packages.oauth2client
- python38Packages.orm
- python38Packages.pandas
- python38Packages.partd
- python38Packages.pecan
- python38Packages.phik
- python38Packages.pyathena
- python38Packages.pygtfs
- python38Packages.pymatgen
- python38Packages.pymysqlsa
- python38Packages.pytest-randomly
- python38Packages.pytest-regressions
- python38Packages.python-telegram-bot
- python38Packages.pytrends
- python38Packages.seaborn
- python38Packages.sqlalchemy (python38Packages.sqlalchemy_1_3)
- python38Packages.sqlalchemy-citext
- python38Packages.sqlalchemy-i18n
- python38Packages.sqlalchemy-utils
- python38Packages.sqlalchemy_1_4
- python38Packages.sqlsoup
- python38Packages.starlette
- python38Packages.telethon-session-sqlalchemy
- python38Packages.tld
- python38Packages.tqdm
- twine (python38Packages.twine)
- python38Packages.vega_datasets
- python38Packages.vidstab
- python38Packages.yfinance
- python39Packages.ColanderAlchemy
- python39Packages.aiocontextvars
- python39Packages.alembic
- python39Packages.azure-core
- python39Packages.azure-storage-blob
- python39Packages.databases
- python39Packages.factory_boy
- python39Packages.flask_sqlalchemy
- python39Packages.geoalchemy2
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-core
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-testutils
- python39Packages.google-resumable-media
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.kombu
- python39Packages.msrest
- python39Packages.oauth2client
- python39Packages.pymysqlsa
- python39Packages.pytest-randomly
- python39Packages.sqlalchemy (python39Packages.sqlalchemy_1_3)
- python39Packages.sqlalchemy-citext
- python39Packages.sqlalchemy-i18n
- python39Packages.sqlalchemy-utils
- python39Packages.sqlalchemy_1_4
- python39Packages.sqlsoup
- python39Packages.starlette
- python39Packages.telethon-session-sqlalchemy
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- truvari
- vorta
- yokadi

  7 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-telegram/default.nix:74:0:
```
   |
74 |     description = "A Matrix-Telegram hybrid puppeting/relaybot bridge";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:15:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `pytest_xdist`.
Near pkgs/development/python-modules/sqlalchemy/1.3.nix:5:3:
```
  |
5 | , pytest_xdist
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:46:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |                                              ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sqlalchemy/1.4.nix:47:3:
```
   |
47 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sqlalchemy/1.3.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytest_xdist`.
Near pkgs/development/python-modules/sqlalchemy/1.4.nix:12:3:
```
   |
12 | , pytest_xdist
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127486` at 06e3c6b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  61 packages marked as broken and skipped:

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
- impressive
- natron
- ocropus
- odpdown
- opentsdb
- pig
- polymake
- processing
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.ignite
- python38Packages.pygmt
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.ignite
- python39Packages.pygmt
- python39Packages.pytorchWithCuda
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- python39Packages.thinc
- rainbowstream
- spark
- spring
- springLobby
- truvari

  4 packages failed to build:

- anki <https://gist.github.com/6fcf5f820cd925703c8a02479ae8b377>
- ankisyncd <https://gist.github.com/227fd0f83dc9ac6aabb19eac3833efbb>
- python38Packages.dask <https://gist.github.com/1b7f9201ec95066b08e50d3ada04913e>
- python38Packages.pymatgen-lammps <https://gist.github.com/6b7af7b33b5d937e0f5282081dbcbe7d>

  1169 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- amidst
- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ...

  122 packages built successfully:

- acd-cli
- clevercsv (python38Packages.clevercsv)
- cum
- deepdiff (python38Packages.deepdiff)
- graph-cli
- jre8 (jre8_headless)
- mailman
- mautrix-telegram
- python38Packages.APScheduler
- python38Packages.ColanderAlchemy
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.aiocontextvars
- python38Packages.aioinflux
- python38Packages.alembic
- python38Packages.apptools
- python38Packages.azure-core
- python38Packages.azure-storage-blob
- python38Packages.bkcharts
- python38Packages.celery
- python38Packages.databases
- python38Packages.factory_boy
- python38Packages.flametree
- python38Packages.flammkuchen
- python38Packages.flask_sqlalchemy
- python38Packages.fonttools
- python38Packages.geoalchemy2
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-core
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-testutils
- python38Packages.google-resumable-media
- python38Packages.gtts
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.huggingface-hub
- python38Packages.influxdb
- python38Packages.kombu
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python38Packages.marshmallow-sqlalchemy
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.monty
- python38Packages.msrest
- python38Packages.oauth2client
- python38Packages.orm
- python38Packages.pandas
- python38Packages.partd
- python38Packages.pecan
- python38Packages.phik
- python38Packages.pyathena
- python38Packages.pyezviz
- python38Packages.pygtfs
- python38Packages.pymatgen
- python38Packages.pymysqlsa
- python38Packages.pytest-randomly
- python38Packages.pytest-regressions
- python38Packages.python-telegram-bot
- python38Packages.pytrends
- python38Packages.seaborn
- python38Packages.sqlalchemy (python38Packages.sqlalchemy_1_3)
- python38Packages.sqlalchemy-citext
- python38Packages.sqlalchemy-i18n
- python38Packages.sqlalchemy-utils
- python38Packages.sqlalchemy_1_4
- python38Packages.sqlsoup
- python38Packages.starlette
- python38Packages.telethon-session-sqlalchemy
- python38Packages.tld
- python38Packages.tqdm
- twine (python38Packages.twine)
- python38Packages.vega_datasets
- python38Packages.vidstab
- python38Packages.yfinance
- python39Packages.ColanderAlchemy
- python39Packages.aiocontextvars
- python39Packages.alembic
- python39Packages.azure-core
- python39Packages.azure-storage-blob
- python39Packages.databases
- python39Packages.factory_boy
- python39Packages.flask_sqlalchemy
- python39Packages.geoalchemy2
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.google-cloud-core
- python39Packages.google-cloud-iam
- python39Packages.google-cloud-kms
- python39Packages.google-cloud-testutils
- python39Packages.google-resumable-media
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.kombu
- python39Packages.msrest
- python39Packages.oauth2client
- python39Packages.pymysqlsa
- python39Packages.pytest-randomly
- python39Packages.sqlalchemy (python39Packages.sqlalchemy_1_3)
- python39Packages.sqlalchemy-citext
- python39Packages.sqlalchemy-i18n
- python39Packages.sqlalchemy-utils
- python39Packages.sqlalchemy_1_4
- python39Packages.sqlsoup
- python39Packages.starlette
- python39Packages.telethon-session-sqlalchemy
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- vorta
- yokadi

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:46:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |                                              ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sqlalchemy/1.4.nix:47:3:
```
   |
47 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/mautrix-telegram/default.nix:24:15:
```
   |
24 |   patches = [ ./0001-Re-add-entrypoint.patch ./0002-Don-t-depend-on-pytest-runner.patch ];
   |               ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-telegram/default.nix:74:0:
```
   |
74 |     description = "A Matrix-Telegram hybrid puppeting/relaybot bridge";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sqlalchemy/1.3.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytest_xdist`.
Near pkgs/development/python-modules/sqlalchemy/1.4.nix:12:3:
```
   |
12 | , pytest_xdist
   |   ^
```
- warning: unused-argument

Unused argument: `pytest_xdist`.
Near pkgs/development/python-modules/sqlalchemy/1.3.nix:5:3:
```
  |
5 | , pytest_xdist
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
