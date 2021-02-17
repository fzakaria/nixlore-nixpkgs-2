From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint: 2.6.0 -> 2.6.2
Date: Wed, 17 Feb 2021 12:39:50 +0000
Message-ID: <113372.c780529213@nixpkgs.nixlore.dev>
In-Reply-To: <113372@nixpkgs.nixlore.dev>
References: <113372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113372#issuecomment-780529213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113372` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- bonfire
- nagstamon

1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  7 packages failed to build and already failed to build on hydra master:

- prospector: log was empty
- python37Packages.aioamqp: log was empty
- python37Packages.pylint-django: log was empty
- python37Packages.rabbitpy: log was empty
- python38Packages.aioamqp: log was empty
- python38Packages.pylint-django: log was empty
- python38Packages.rabbitpy: log was empty

448 packages built:

- ansible-lint (python38Packages.ansible-lint)
- apache-airflow (python37Packages.apache-airflow)
- appdaemon
- archivy
- aws-google-auth
- azure-cli
- backintime (backintime-qt)
- backintime-common
- breezy (python38Packages.breezy)
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- buku
- cabal2nix
- check_systemd
- cmake-format
- cmake-language-server
- conan
- coursera-dl
- cq-editor
- datasette (python38Packages.datasette)
- dep2nix
- devpi-client
- dvc-with-remotes
- evdevremapkeys
- flatpak-builder
- gajim
- google-music-scripts
- home-assistant
- hydra-unstable
- i3pystatus
- jira-cli
- jrnl
- keepkey_agent (python38Packages.keepkey_agent)
- ledger-autosync
- ledger_agent (python38Packages.ledger_agent)
- lexicon
- luigi
- lutris
- lutris-free
- lutris-unwrapped
- maestral (python38Packages.maestral)
- maestral-gui
- mnemosyne
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- pantalaimon
- pass-secret-service
- passExtensions.pass-import
- pgcli (python38Packages.pgcli)
- piston-cli
- python37Packages.PyRMVtransport
- python37Packages.aioeafm
- python37Packages.aioguardian
- python37Packages.aiohomekit
- python37Packages.aioswitcher
- python37Packages.ansible-kernel
- python37Packages.ansible-lint
- python37Packages.ansible-runner
- python37Packages.anyio
- python37Packages.aria2p
- python37Packages.astroquery
- python37Packages.axis
- python37Packages.azure-appconfiguration
- python37Packages.azure-applicationinsights
- python37Packages.azure-batch
- python37Packages.azure-core
- python37Packages.azure-eventgrid
- python37Packages.azure-functions-devops-build
- python37Packages.azure-graphrbac
- python37Packages.azure-identity
- python37Packages.azure-keyvault
- python37Packages.azure-keyvault-administration
- python37Packages.azure-keyvault-certificates
- python37Packages.azure-keyvault-keys
- python37Packages.azure-keyvault-secrets
- python37Packages.azure-loganalytics
- python37Packages.azure-mgmt-advisor
- python37Packages.azure-mgmt-apimanagement
- python37Packages.azure-mgmt-appconfiguration
- python37Packages.azure-mgmt-applicationinsights
- python37Packages.azure-mgmt-authorization
- python37Packages.azure-mgmt-batch
- python37Packages.azure-mgmt-batchai
- python37Packages.azure-mgmt-billing
- python37Packages.azure-mgmt-botservice
- python37Packages.azure-mgmt-cdn
- python37Packages.azure-mgmt-cognitiveservices
- python37Packages.azure-mgmt-commerce
- python37Packages.azure-mgmt-common
- python37Packages.azure-mgmt-compute
- python37Packages.azure-mgmt-consumption
- python37Packages.azure-mgmt-containerinstance
- python37Packages.azure-mgmt-containerregistry
- python37Packages.azure-mgmt-containerservice
- python37Packages.azure-mgmt-core
- python37Packages.azure-mgmt-cosmosdb
- python37Packages.azure-mgmt-databoxedge
- python37Packages.azure-mgmt-datafactory
- python37Packages.azure-mgmt-datalake-analytics
- python37Packages.azure-mgmt-datalake-store
- python37Packages.azure-mgmt-datamigration
- python37Packages.azure-mgmt-deploymentmanager
- python37Packages.azure-mgmt-devspaces
- python37Packages.azure-mgmt-devtestlabs
- python37Packages.azure-mgmt-dns
- python37Packages.azure-mgmt-eventgrid
- python37Packages.azure-mgmt-eventhub
- python37Packages.azure-mgmt-hanaonazure
- python37Packages.azure-mgmt-hdinsight
- python37Packages.azure-mgmt-imagebuilder
- python37Packages.azure-mgmt-iotcentral
- python37Packages.azure-mgmt-iothub
- python37Packages.azure-mgmt-iothubprovisioningservices
- python37Packages.azure-mgmt-keyvault
- python37Packages.azure-mgmt-kusto
- python37Packages.azure-mgmt-loganalytics
- python37Packages.azure-mgmt-logic
- python37Packages.azure-mgmt-machinelearningcompute
- python37Packages.azure-mgmt-managedservices
- python37Packages.azure-mgmt-managementgroups
- python37Packages.azure-mgmt-managementpartner
- python37Packages.azure-mgmt-maps
- python37Packages.azure-mgmt-marketplaceordering
- python37Packages.azure-mgmt-media
- python37Packages.azure-mgmt-monitor
- python37Packages.azure-mgmt-msi
- python37Packages.azure-mgmt-netapp
- python37Packages.azure-mgmt-network
- python37Packages.azure-mgmt-notificationhubs
- python37Packages.azure-mgmt-policyinsights
- python37Packages.azure-mgmt-powerbiembedded
- python37Packages.azure-mgmt-privatedns
- python37Packages.azure-mgmt-rdbms
- python37Packages.azure-mgmt-recoveryservices
- python37Packages.azure-mgmt-recoveryservicesbackup
- python37Packages.azure-mgmt-redhatopenshift
- python37Packages.azure-mgmt-redis
- python37Packages.azure-mgmt-relay
- python37Packages.azure-mgmt-reservations
- python37Packages.azure-mgmt-resource
- python37Packages.azure-mgmt-scheduler
- python37Packages.azure-mgmt-search
- python37Packages.azure-mgmt-security
- python37Packages.azure-mgmt-servicebus
- python37Packages.azure-mgmt-servicefabric
- python37Packages.azure-mgmt-signalr
- python37Packages.azure-mgmt-sql
- python37Packages.azure-mgmt-sqlvirtualmachine
- python37Packages.azure-mgmt-storage
- python37Packages.azure-mgmt-subscription
- python37Packages.azure-mgmt-synapse
- python37Packages.azure-mgmt-trafficmanager
- python37Packages.azure-mgmt-web
- python37Packages.azure-multiapi-storage
- python37Packages.azure-servicebus
- python37Packages.azure-servicefabric
- python37Packages.azure-storage-blob
- python37Packages.azure-storage-file-share
- python37Packages.azure-synapse-accesscontrol
- python37Packages.azure-synapse-artifacts
- python37Packages.azure-synapse-spark
- python37Packages.backoff
- python37Packages.breezy
- python37Packages.browser-cookie3
- python37Packages.bugwarrior
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-ui
- python37Packages.censys
- python37Packages.check-manifest
- python37Packages.datasette
- python37Packages.diff_cover
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.fastapi
- python37Packages.google-music
- python37Packages.google-music-utils
- python37Packages.gradient
- python37Packages.gradient-utils
- python37Packages.gtts
- python37Packages.httpx
- python37Packages.hypothesis-auto
- python37Packages.ircrobots
- python37Packages.jeepney
- python37Packages.keepkey_agent
- python37Packages.keyring
- python37Packages.labelbox
- python37Packages.launchpadlib
- python37Packages.ledger_agent
- python37Packages.libagent
- python37Packages.maestral
- python37Packages.msrest
- python37Packages.msrestazure
- python37Packages.myfitnesspal
- python37Packages.nagiosplugin
- python37Packages.ndjson
- python37Packages.ofxclient
- python37Packages.pamqp
- python37Packages.perfplot
- python37Packages.pgcli
- python37Packages.phik
- python37Packages.poetry
- python37Packages.pyairnow
- python37Packages.pyee
- python37Packages.pyfuse3
- python37Packages.pyicloud
- python37Packages.pylint
- python37Packages.pylint-celery
- python37Packages.pylint-flask
- python37Packages.pylint-plugin-utils
- python37Packages.pyls-black
- python37Packages.pyls-isort
- python37Packages.pyls-mypy
- python37Packages.pyls-spyder
- python37Packages.pynput
- python37Packages.pyppeteer
- python37Packages.pyscreenshot
- python37Packages.pysnow
- python37Packages.pysonos
- python37Packages.pytest-pylint
- python37Packages.pytest-trio
- python37Packages.python-daemon
- python37Packages.python-language-server
- python37Packages.pytile
- python37Packages.respx
- python37Packages.rich
- python37Packages.roombapy
- python37Packages.salmon-mail
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.secretstorage
- python37Packages.setuptools-lint
- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python37Packages.spyder
- python37Packages.spyder_3
- python37Packages.staticjinja
- python37Packages.teslajsonpy
- python37Packages.tinydb
- python37Packages.toggl-cli
- python37Packages.toonapi
- python37Packages.trezor_agent
- python37Packages.trio
- python37Packages.url-normalize
- python37Packages.vsts
- python37Packages.vsts-cd-manager
- python37Packages.webthing
- python37Packages.wled
- python38Packages.PyRMVtransport
- python38Packages.aioeafm
- python38Packages.aioguardian
- python38Packages.aiohomekit
- python38Packages.aioswitcher
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.anyio
- python38Packages.aria2p
- python38Packages.astroquery
- python38Packages.axis
- python38Packages.azure-appconfiguration
- python38Packages.azure-applicationinsights
- python38Packages.azure-batch
- python38Packages.azure-core
- python38Packages.azure-eventgrid
- python38Packages.azure-functions-devops-build
- python38Packages.azure-graphrbac
- python38Packages.azure-identity
- python38Packages.azure-keyvault
- python38Packages.azure-keyvault-administration
- python38Packages.azure-keyvault-certificates
- python38Packages.azure-keyvault-keys
- python38Packages.azure-keyvault-secrets
- python38Packages.azure-loganalytics
- python38Packages.azure-mgmt-advisor
- python38Packages.azure-mgmt-apimanagement
- python38Packages.azure-mgmt-appconfiguration
- python38Packages.azure-mgmt-applicationinsights
- python38Packages.azure-mgmt-authorization
- python38Packages.azure-mgmt-batch
- python38Packages.azure-mgmt-batchai
- python38Packages.azure-mgmt-billing
- python38Packages.azure-mgmt-botservice
- python38Packages.azure-mgmt-cdn
- python38Packages.azure-mgmt-cognitiveservices
- python38Packages.azure-mgmt-commerce
- python38Packages.azure-mgmt-common
- python38Packages.azure-mgmt-compute
- python38Packages.azure-mgmt-consumption
- python38Packages.azure-mgmt-containerinstance
- python38Packages.azure-mgmt-containerregistry
- python38Packages.azure-mgmt-containerservice
- python38Packages.azure-mgmt-core
- python38Packages.azure-mgmt-cosmosdb
- python38Packages.azure-mgmt-databoxedge
- python38Packages.azure-mgmt-datafactory
- python38Packages.azure-mgmt-datalake-analytics
- python38Packages.azure-mgmt-datalake-store
- python38Packages.azure-mgmt-datamigration
- python38Packages.azure-mgmt-deploymentmanager
- python38Packages.azure-mgmt-devspaces
- python38Packages.azure-mgmt-devtestlabs
- python38Packages.azure-mgmt-dns
- python38Packages.azure-mgmt-eventgrid
- python38Packages.azure-mgmt-eventhub
- python38Packages.azure-mgmt-hanaonazure
- python38Packages.azure-mgmt-hdinsight
- python38Packages.azure-mgmt-imagebuilder
- python38Packages.azure-mgmt-iotcentral
- python38Packages.azure-mgmt-iothub
- python38Packages.azure-mgmt-iothubprovisioningservices
- python38Packages.azure-mgmt-keyvault
- python38Packages.azure-mgmt-kusto
- python38Packages.azure-mgmt-loganalytics
- python38Packages.azure-mgmt-logic
- python38Packages.azure-mgmt-machinelearningcompute
- python38Packages.azure-mgmt-managedservices
- python38Packages.azure-mgmt-managementgroups
- python38Packages.azure-mgmt-managementpartner
- python38Packages.azure-mgmt-maps
- python38Packages.azure-mgmt-marketplaceordering
- python38Packages.azure-mgmt-media
- python38Packages.azure-mgmt-monitor
- python38Packages.azure-mgmt-msi
- python38Packages.azure-mgmt-netapp
- python38Packages.azure-mgmt-network
- python38Packages.azure-mgmt-notificationhubs
- python38Packages.azure-mgmt-policyinsights
- python38Packages.azure-mgmt-powerbiembedded
- python38Packages.azure-mgmt-privatedns
- python38Packages.azure-mgmt-rdbms
- python38Packages.azure-mgmt-recoveryservices
- python38Packages.azure-mgmt-recoveryservicesbackup
- python38Packages.azure-mgmt-redhatopenshift
- python38Packages.azure-mgmt-redis
- python38Packages.azure-mgmt-relay
- python38Packages.azure-mgmt-reservations
- python38Packages.azure-mgmt-resource
- python38Packages.azure-mgmt-scheduler
- python38Packages.azure-mgmt-search
- python38Packages.azure-mgmt-security
- python38Packages.azure-mgmt-servicebus
- python38Packages.azure-mgmt-servicefabric
- python38Packages.azure-mgmt-signalr
- python38Packages.azure-mgmt-sql
- python38Packages.azure-mgmt-sqlvirtualmachine
- python38Packages.azure-mgmt-storage
- python38Packages.azure-mgmt-subscription
- python38Packages.azure-mgmt-synapse
- python38Packages.azure-mgmt-trafficmanager
- python38Packages.azure-mgmt-web
- python38Packages.azure-multiapi-storage
- python38Packages.azure-servicebus
- python38Packages.azure-servicefabric
- python38Packages.azure-storage-blob
- python38Packages.azure-storage-file-share
- python38Packages.azure-synapse-accesscontrol
- python38Packages.azure-synapse-artifacts
- python38Packages.azure-synapse-spark
- python38Packages.backoff
- python38Packages.brother
- python38Packages.browser-cookie3
- python38Packages.bugwarrior
- python38Packages.censys
- python38Packages.check-manifest
- python38Packages.diff_cover
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.google-music
- python38Packages.google-music-utils
- python38Packages.gradient
- python38Packages.gradient-utils
- python38Packages.gtts
- python38Packages.httpx
- python38Packages.hypothesis-auto
- python38Packages.ircrobots
- python38Packages.jeepney
- python38Packages.keyring
- python38Packages.labelbox
- python38Packages.launchpadlib
- python38Packages.libagent
- python38Packages.msrest
- python38Packages.msrestazure
- python38Packages.myfitnesspal
- python38Packages.nagiosplugin
- python38Packages.ndjson
- python38Packages.ofxclient
- python38Packages.pamqp
- python38Packages.perfplot
- python38Packages.phik
- python38Packages.poetry
- python38Packages.pyairnow
- python38Packages.pyee
- python38Packages.pyfuse3
- python38Packages.pyicloud
- python38Packages.pylint
- python38Packages.pylint-celery
- python38Packages.pylint-flask
- python38Packages.pylint-plugin-utils
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.pynput
- python38Packages.pyppeteer
- python38Packages.pyscreenshot
- python38Packages.pysnow
- python38Packages.pysonos
- python38Packages.pytest-pylint
- python38Packages.pytest-trio
- python38Packages.python-daemon
- python38Packages.python-language-server
- python38Packages.pytile
- python38Packages.respx
- python38Packages.rich
- python38Packages.roombapy
- python38Packages.salmon-mail
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.secretstorage
- python38Packages.setuptools-lint
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- staticjinja (python38Packages.staticjinja)
- python38Packages.surepy
- python38Packages.teslajsonpy
- python38Packages.tinydb
- python38Packages.toggl-cli
- python38Packages.toonapi
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.trio
- python38Packages.url-normalize
- python38Packages.vsts
- python38Packages.vsts-cd-manager
- python38Packages.webthing
- python38Packages.wled
- remarkable-mouse
- sublime-music
- theharvester
- thonny
- topydo
- urlwatch
- vcstool
- vorta

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

apache-airflow:

Unused argument: `fetchPypi`.
Near pkgs/development/python-modules/apache-airflow/default.nix:4:3:
```
  |
4 | , fetchPypi
  |   ^
```
Unused argument: `enum34`.
Near pkgs/development/python-modules/apache-airflow/default.nix:50:3:
```
   |
50 | , enum34
   |   ^
```
Unused argument: `typing`.
Near pkgs/development/python-modules/apache-airflow/default.nix:51:3:
```
   |
51 | , typing
   |   ^
```
Unused argument: `python`.
Near pkgs/development/python-modules/apache-airflow/default.nix:53:3:
```
   |
53 | , python
   |   ^
```
backintime-common:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sync/backintime/common.nix:43:5:
```
   |
43 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/sync/backintime/common.nix:44:5:
```
   |
44 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

backintime:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/sync/backintime/common.nix:43:5:
```
   |
43 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/sync/backintime/common.nix:44:5:
```
   |
44 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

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
buildbot:

Unused argument: `future`.
Near pkgs/development/python-modules/buildbot/default.nix:2:44:
```
  |
2 |   python, twisted, jinja2, zope_interface, future, sqlalchemy,
  |                                            ^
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
buku:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '@pytest.mark.slowtest' doesn't match anything in file 'tests/test_bukuDb.py'
```
Please check the offending substituteInPlace for typos or changes in source.

conan:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'PyYAML>=3.11, <3.14.0' doesn't match anything in file 'conans/requirements.txt'
```
Please check the offending substituteInPlace for typos or changes in source.

hydra-unstable:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/hydra/common.nix:133:5:
```
    |
133 |     license = licenses.gpl3;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:81:3:
```
   |
81 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:81:3:
```
   |
81 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:81:3:
```
   |
81 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:81:3:
```
   |
81 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:81:3:
```
   |
81 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
subversion is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:81:3:
```
   |
81 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:81:3:
```
   |
81 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchFromGitHub`.
Near pkgs/development/tools/misc/hydra/common.nix:1:40:
```
  |
1 | { stdenv, nix, perlPackages, buildEnv, fetchFromGitHub
  |                                        ^
```
Unused argument: `darcs`.
Near pkgs/development/tools/misc/hydra/common.nix:3:23:
```
  |
3 | , top-git, mercurial, darcs, subversion, breezy, openssl, bzip2, libxslt
  |                       ^
```
Unused argument: `guile`.
Near pkgs/development/tools/misc/hydra/common.nix:4:3:
```
  |
4 | , guile, perl, postgresql, nukeReferences, git, boehmgc, nlohmann_json
  |   ^
```
i3pystatus:

Unused argument: `wrapGAppsHook`.
Near pkgs/applications/window-managers/i3/pystatus.nix:7:3:
```
  |
7 | , wrapGAppsHook
  |   ^
```
lutris-free:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
lutris:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
lutris-unwrapped:

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/lutris/default.nix:1:49:
```
  |
1 | { buildPythonApplication, lib, fetchFromGitHub, fetchpatch
  |                                                 ^
```
nix-prefetch-bzr:

Package is missing a license

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:22:5:
```
   |
22 |     meta = with lib; {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/package-management/nix-prefetch-scripts/default.nix:13:5:
```
   |
13 |     installPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

passExtensions.pass-import:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/pass/extensions/import.nix:25:15:
```
   |
25 |   patches = [ ./0001-Fix-installation-with-Nix.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `pass`.
Near pkgs/tools/security/pass/extensions/import.nix:1:16:
```
  |
1 | { lib, stdenv, pass, fetchFromGitHub, pythonPackages, makeWrapper, fetchpatch }:
  |                ^
```
Unused argument: `fetchpatch`.
Near pkgs/tools/security/pass/extensions/import.nix:1:68:
```
  |
1 | { lib, stdenv, pass, fetchFromGitHub, pythonPackages, makeWrapper, fetchpatch }:
  |                                                                    ^
```
python37Packages.aioamqp:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.aioeafm:

Unused argument: `async-timeout`.
Near pkgs/development/python-modules/aioeafm/default.nix:3:3:
```
  |
3 | , async-timeout
  |   ^
```
python37Packages.aioguardian:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-asyncio-dgram-1.1.1

Near pkgs/development/python-modules/aioguardian/default.nix:40:3:
```
   |
40 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/aioguardian/default.nix:33:3:
```
   |
33 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `cryptography`.
Near pkgs/development/python-modules/aioguardian/default.nix:7:3:
```
  |
7 | , cryptography
  |   ^
```
python37Packages.ansible-kernel:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.astroquery:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-appconfiguration:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Unused argument: `isPy27`.
Near pkgs/development/python-modules/azure-appconfiguration/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy27
  |                                       ^
```
python37Packages.azure-applicationinsights:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-batch:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-functions-devops-build:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-graphrbac:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-identity:

Unused argument: `isPy38`.
Near pkgs/development/python-modules/azure-identity/default.nix:3:3:
```
  |
3 | , isPy38
  |   ^
```
python37Packages.azure-keyvault-certificates:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-keyvault-certificates/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-keyvault-certificates/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-keyvault-keys:

Unused argument: `azure-nspkg`.
Near pkgs/development/python-modules/azure-keyvault-keys/default.nix:5:3:
```
  |
5 | , azure-nspkg
  |   ^
```
python37Packages.azure-keyvault-secrets:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-loganalytics:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-advisor:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-applicationinsights:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-applicationinsights/default.nix:3:3:
```
  |
3 | , python
  |   ^
```
python37Packages.azure-mgmt-authorization:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-batchai:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:7:3:
```
  |
7 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:8:3:
```
  |
8 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-batch:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-billing:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
```
Please check the offending substituteInPlace for typos or changes in source.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:7:3:
```
  |
7 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:8:3:
```
  |
8 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-cdn:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-cognitiveservices:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-commerce:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'wheel==0.30.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-commerce/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-commerce/default.nix:9:3:
```
  |
9 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-common:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-compute:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:7:3:
```
  |
7 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-consumption:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-containerinstance:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-containerservice:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-core:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-core/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-core/default.nix:6:3:
```
  |
6 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-cosmosdb:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-datafactory:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-datalake-analytics:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datalake-analytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-datalake-analytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-datalake-store:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
Unused argument: `pythonNamespacesHook`.
Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:6:3:
```
  |
6 | , pythonNamespacesHook
  |   ^
```
python37Packages.azure-mgmt-datamigration:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python37Packages.azure-mgmt-devspaces:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-devtestlabs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-devtestlabs/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python37Packages.azure-mgmt-dns:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-eventhub:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-hanaonazure:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-iotcentral:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-iothub:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-iothubprovisioningservices:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-keyvault:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-loganalytics:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-machinelearningcompute:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-managementgroups:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-managementpartner:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-maps:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-marketplaceordering:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-media:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-monitor:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-monitor/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python37Packages.azure-mgmt-msi:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-msi/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-msi/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-network:

Unused argument: `azure-mgmt-common`.
Near pkgs/development/python-modules/azure-mgmt-network/default.nix:5:3:
```
  |
5 | , azure-mgmt-common
  |   ^
```
python37Packages.azure-mgmt-notificationhubs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-powerbiembedded:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-recoveryservicesbackup:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-redhatopenshift:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-redhatopenshift/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python37Packages.azure-mgmt-redis:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-relay:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-relay/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-relay/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-reservations:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-scheduler:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-servicebus:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-servicefabric:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-servicefabric/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-servicefabric/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python37Packages.azure-mgmt-signalr:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-sql:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-storage:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python37Packages.azure-mgmt-synapse:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.azure-mgmt-trafficmanager:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-mgmt-web:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-multiapi-storage:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-multiapi-storage/default.nix:1:8:
```
  |
1 | { lib, python, buildPythonPackage, fetchPypi, isPy27
  |        ^
```
python37Packages.azure-servicefabric:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-storage-blob:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.azure-storage-file-share:

Unused argument: `futures`.
Near pkgs/development/python-modules/azure-storage-file-share/default.nix:10:3:
```
   |
10 | , futures
   |   ^
```
python37Packages.azure-synapse-accesscontrol:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.azure-synapse-artifacts:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.azure-synapse-spark:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.breezy:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/breezy/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.browser-cookie3:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/browser-cookie3/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.bugwarrior:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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
Unused argument: `future`.
Near pkgs/development/python-modules/buildbot/default.nix:2:44:
```
  |
2 |   python, twisted, jinja2, zope_interface, future, sqlalchemy,
  |                                            ^
```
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
python37Packages.check-manifest:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.diff_cover:

Unused argument: `flake8`.
Near pkgs/development/python-modules/diff_cover/default.nix:9:3:
```
  |
9 | , flake8
  |   ^
```
python37Packages.entrance:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.entrance-with-router-features:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.google-music:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.gradient:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.gtts:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/gtts/default.nix:41:3:
```
   |
41 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md

python37Packages.jeepney:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jeepney/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jeepney/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.keepkey_agent:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/keepkey_agent/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.keyring:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.launchpadlib:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/launchpadlib/default.nix:44:5:
```
   |
44 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.ledger_agent:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/ledger_agent/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.libagent:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libagent/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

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
python37Packages.ofxclient:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ofxclient/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pamqp:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pamqp/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.phik:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pyee:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pyfuse3:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyfuse3/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.pylint-celery:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-celery/default.nix:32:5:
```
   |
32 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pylint-django:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-django/default.nix:45:5:
```
   |
45 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.pylint-flask:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-flask/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pylint-plugin-utils:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-plugin-utils/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.pyls-black:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pyls-black/default.nix:18:3:
```
   |
18 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md

python37Packages.pyls-isort:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pyls-mypy:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/pyls-mypy/default.nix:3:26:
```
  |
3 | , pytestCheckHook, mock, isPy3k, pytestcov, coverage
  |                          ^
```
python37Packages.pynput:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynput/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pyppeteer:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.PyRMVtransport:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pysnow:

Unused argument: `fetchPypi`.
Near pkgs/development/python-modules/pysnow/default.nix:3:3:
```
  |
3 | , fetchPypi
  |   ^
```
python37Packages.pytest-pylint:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.pytest-trio:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-pytest-6.1.2

Near pkgs/development/python-modules/pytest-trio/default.nix:23:3:
```
   |
23 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pytest-trio/default.nix:16:3:
```
   |
16 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `python`.
Near pkgs/development/python-modules/pytest-trio/default.nix:2:9:
```
  |
2 | , trio, python, async_generator, hypothesis, outcome, pytest }:
  |         ^
```
python37Packages.python-daemon:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-daemon/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.python-language-server:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-rope-0.18.0

Near pkgs/development/python-modules/python-language-server/default.nix:48:3:
```
   |
48 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/python-language-server/default.nix:33:3:
```
   |
33 |   propagatedBuildInputs = [ setuptools jedi pluggy future python-jsonrpc-server ujson ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python37Packages.pytile:

Unused argument: `async-timeout`.
Near pkgs/development/python-modules/pytile/default.nix:3:3:
```
  |
3 | , async-timeout
  |   ^
```
python37Packages.rabbitpy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/rabbitpy/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.respx:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-httpx-0.16.1

Near pkgs/development/python-modules/respx/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/respx/default.nix:30:3:
```
   |
30 |   propagatedBuildInputs = [ httpx ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `attrs`.
Near pkgs/development/python-modules/respx/default.nix:2:3:
```
  |
2 | , attrs
  |   ^
```
Unused argument: `xmltodict`.
Near pkgs/development/python-modules/respx/default.nix:11:3:
```
   |
11 | , xmltodict
   |   ^
```
python37Packages.salmon-mail:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/salmon-mail/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.secretstorage:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.setuptools-lint:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.snowflake-connector-python:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''boto3>=1.4.4,<1.16',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''cryptography>=2.5.0,<3.0.0',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''idna<2.10',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''requests<2.24.0',' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:72:3:
```
   |
72 |   meta = with lib; {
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

python37Packages.spyder_3:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.spyder:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.teslajsonpy:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/teslajsonpy/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.tinydb:

Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/tinydb/default.nix:8:3:
```
  |
8 | , pytestrunner
  |   ^
```
python37Packages.toggl-cli:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'inquirer==2.6.3' doesn't match anything in file 'requirements.txt'
substituteStream(): WARNING: pattern 'notify-py==0.2.2' doesn't match anything in file 'requirements.txt'
```
Please check the offending substituteInPlace for typos or changes in source.

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-pbr-5.5.1

Near pkgs/development/python-modules/toggl-cli/default.nix:38:3:
```
   |
38 |   checkInputs = [ pbr pytest pytestcov pytest-mock faker factory_boy ];
   |   ^
```
Near pkgs/development/python-modules/toggl-cli/default.nix:52:3:
```
   |
52 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/toggl-cli/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonAtLeast, pythonOlder
  |                                       ^
```
python37Packages.trezor_agent:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/trezor_agent/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.vsts-cd-manager:

Unused argument: `isPy27`.
Near pkgs/development/python-modules/vsts-cd-manager/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy27
  |                                       ^
```
python38Packages.aioamqp:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.aioeafm:

Unused argument: `async-timeout`.
Near pkgs/development/python-modules/aioeafm/default.nix:3:3:
```
  |
3 | , async-timeout
  |   ^
```
python38Packages.aioguardian:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-asyncio-dgram-1.1.1

Near pkgs/development/python-modules/aioguardian/default.nix:40:3:
```
   |
40 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/aioguardian/default.nix:33:3:
```
   |
33 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `cryptography`.
Near pkgs/development/python-modules/aioguardian/default.nix:7:3:
```
  |
7 | , cryptography
  |   ^
```
python38Packages.ansible-kernel:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.astroquery:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-appconfiguration:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Unused argument: `isPy27`.
Near pkgs/development/python-modules/azure-appconfiguration/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy27
  |                                       ^
```
python38Packages.azure-applicationinsights:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-batch:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-functions-devops-build:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-graphrbac:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-identity:

Unused argument: `isPy38`.
Near pkgs/development/python-modules/azure-identity/default.nix:3:3:
```
  |
3 | , isPy38
  |   ^
```
python38Packages.azure-keyvault-certificates:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-keyvault-certificates/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-keyvault-certificates/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-keyvault-keys:

Unused argument: `azure-nspkg`.
Near pkgs/development/python-modules/azure-keyvault-keys/default.nix:5:3:
```
  |
5 | , azure-nspkg
  |   ^
```
python38Packages.azure-keyvault-secrets:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-loganalytics:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-advisor:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-applicationinsights:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-applicationinsights/default.nix:3:3:
```
  |
3 | , python
  |   ^
```
python38Packages.azure-mgmt-authorization:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-batchai:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:7:3:
```
  |
7 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:8:3:
```
  |
8 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-batch:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-billing:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
```
Please check the offending substituteInPlace for typos or changes in source.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:7:3:
```
  |
7 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:8:3:
```
  |
8 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-cdn:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-cognitiveservices:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-commerce:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'wheel==0.30.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-commerce/default.nix:8:3:
```
  |
8 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-commerce/default.nix:9:3:
```
  |
9 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-common:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-compute:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:7:3:
```
  |
7 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-consumption:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-containerinstance:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-containerservice:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-core:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-core/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-core/default.nix:6:3:
```
  |
6 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-cosmosdb:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-datafactory:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-datalake-analytics:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datalake-analytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-datalake-analytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-datalake-store:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
Unused argument: `pythonNamespacesHook`.
Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:6:3:
```
  |
6 | , pythonNamespacesHook
  |   ^
```
python38Packages.azure-mgmt-datamigration:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python38Packages.azure-mgmt-devspaces:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-devtestlabs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-devtestlabs/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python38Packages.azure-mgmt-dns:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-eventhub:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-hanaonazure:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-iotcentral:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-iothub:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-iothubprovisioningservices:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-keyvault:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-loganalytics:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-machinelearningcompute:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-managementgroups:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-managementpartner:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-maps:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-marketplaceordering:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-media:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-monitor:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-monitor/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python38Packages.azure-mgmt-msi:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-msi/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-msi/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-network:

Unused argument: `azure-mgmt-common`.
Near pkgs/development/python-modules/azure-mgmt-network/default.nix:5:3:
```
  |
5 | , azure-mgmt-common
  |   ^
```
python38Packages.azure-mgmt-notificationhubs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-powerbiembedded:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-recoveryservicesbackup:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-redhatopenshift:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-redhatopenshift/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python38Packages.azure-mgmt-redis:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-relay:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-relay/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-relay/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-reservations:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-scheduler:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-servicebus:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-servicefabric:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-servicefabric/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-servicefabric/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
python38Packages.azure-mgmt-signalr:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-sql:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-storage:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
python38Packages.azure-mgmt-synapse:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.azure-mgmt-trafficmanager:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-mgmt-web:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-multiapi-storage:

Unused argument: `python`.
Near pkgs/development/python-modules/azure-multiapi-storage/default.nix:1:8:
```
  |
1 | { lib, python, buildPythonPackage, fetchPypi, isPy27
  |        ^
```
python38Packages.azure-servicefabric:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-storage-blob:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.azure-storage-file-share:

Unused argument: `futures`.
Near pkgs/development/python-modules/azure-storage-file-share/default.nix:10:3:
```
   |
10 | , futures
   |   ^
```
python38Packages.azure-synapse-accesscontrol:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.azure-synapse-artifacts:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.azure-synapse-spark:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.brother:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.browser-cookie3:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/browser-cookie3/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.bugwarrior:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.check-manifest:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.diff_cover:

Unused argument: `flake8`.
Near pkgs/development/python-modules/diff_cover/default.nix:9:3:
```
  |
9 | , flake8
  |   ^
```
python38Packages.entrance:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.entrance-with-router-features:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.google-music:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gradient:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gtts:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/gtts/default.nix:41:3:
```
   |
41 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md

python38Packages.jeepney:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/jeepney/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jeepney/default.nix:36:3:
```
   |
36 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.keyring:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.launchpadlib:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/launchpadlib/default.nix:44:5:
```
   |
44 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.libagent:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libagent/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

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
python38Packages.ofxclient:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ofxclient/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pamqp:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pamqp/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.phik:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pyee:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pyfuse3:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyfuse3/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.pylint-celery:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-celery/default.nix:32:5:
```
   |
32 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pylint-django:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-django/default.nix:45:5:
```
   |
45 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.pylint-flask:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-flask/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pylint-plugin-utils:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pylint-plugin-utils/default.nix:34:5:
```
   |
34 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.pyls-black:

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pyls-black/default.nix:18:3:
```
   |
18 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md

python38Packages.pyls-isort:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pyls-mypy:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Unused argument: `isPy3k`.
Near pkgs/development/python-modules/pyls-mypy/default.nix:3:26:
```
  |
3 | , pytestCheckHook, mock, isPy3k, pytestcov, coverage
  |                          ^
```
python38Packages.pynput:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynput/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pyppeteer:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.PyRMVtransport:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pysnow:

Unused argument: `fetchPypi`.
Near pkgs/development/python-modules/pysnow/default.nix:3:3:
```
  |
3 | , fetchPypi
  |   ^
```
python38Packages.pytest-pylint:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.pytest-trio:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pytest-6.1.2

Near pkgs/development/python-modules/pytest-trio/default.nix:23:3:
```
   |
23 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pytest-trio/default.nix:16:3:
```
   |
16 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `python`.
Near pkgs/development/python-modules/pytest-trio/default.nix:2:9:
```
  |
2 | , trio, python, async_generator, hypothesis, outcome, pytest }:
  |         ^
```
python38Packages.python-daemon:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-daemon/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.python-language-server:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-rope-0.18.0

Near pkgs/development/python-modules/python-language-server/default.nix:48:3:
```
   |
48 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/python-language-server/default.nix:33:3:
```
   |
33 |   propagatedBuildInputs = [ setuptools jedi pluggy future python-jsonrpc-server ujson ]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.pytile:

Unused argument: `async-timeout`.
Near pkgs/development/python-modules/pytile/default.nix:3:3:
```
  |
3 | , async-timeout
  |   ^
```
python38Packages.rabbitpy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/rabbitpy/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.respx:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-httpx-0.16.1

Near pkgs/development/python-modules/respx/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/respx/default.nix:30:3:
```
   |
30 |   propagatedBuildInputs = [ httpx ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `attrs`.
Near pkgs/development/python-modules/respx/default.nix:2:3:
```
  |
2 | , attrs
  |   ^
```
Unused argument: `xmltodict`.
Near pkgs/development/python-modules/respx/default.nix:11:3:
```
   |
11 | , xmltodict
   |   ^
```
python38Packages.salmon-mail:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/salmon-mail/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.secretstorage:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.setuptools-lint:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.snowflake-connector-python:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''boto3>=1.4.4,<1.16',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''cryptography>=2.5.0,<3.0.0',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''idna<2.10',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''requests<2.24.0',' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:72:3:
```
   |
72 |   meta = with lib; {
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

python38Packages.spyder_3:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.teslajsonpy:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/teslajsonpy/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python38Packages.tinydb:

Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/tinydb/default.nix:8:3:
```
  |
8 | , pytestrunner
  |   ^
```
python38Packages.toggl-cli:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'inquirer==2.6.3' doesn't match anything in file 'requirements.txt'
substituteStream(): WARNING: pattern 'notify-py==0.2.2' doesn't match anything in file 'requirements.txt'
```
Please check the offending substituteInPlace for typos or changes in source.

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pbr-5.5.1

Near pkgs/development/python-modules/toggl-cli/default.nix:38:3:
```
   |
38 |   checkInputs = [ pbr pytest pytestcov pytest-mock faker factory_boy ];
   |   ^
```
Near pkgs/development/python-modules/toggl-cli/default.nix:52:3:
```
   |
52 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/toggl-cli/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonAtLeast, pythonOlder
  |                                       ^
```
python38Packages.vsts-cd-manager:

Unused argument: `isPy27`.
Near pkgs/development/python-modules/vsts-cd-manager/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, isPy27
  |                                       ^
```
tests.nixos-functions.nixosTest-test:

Package does not have a maintainer. Consider adding yourself?

Near nixos/lib/testing-python.nix:64:7:
```
   |
64 |       buildCommand =
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near nixos/lib/testing-python.nix:64:7:
```
   |
64 |       buildCommand =
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
