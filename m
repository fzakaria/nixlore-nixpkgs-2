From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Thu, 07 Jan 2021 08:51:52 +0000
Message-ID: <108378.c755976921@nixpkgs.nixlore.dev>
In-Reply-To: <108378@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#issuecomment-755976921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108378` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- python37Packages.pytest-quickcheck
- python38Packages.pytest-quickcheck
- python39Packages.databases
- python39Packages.orm
- python39Packages.pytest-quickcheck
- python39Packages.starlette

  11 packages failed to build and are new build failures:

- google-music-scripts: log was empty
- python37Packages.fastapi: log was empty
- python37Packages.fastdiff: log https://hastebin.com/raw/tasesugobu <https://hastebin.com/raw/tasesugobu>
- python37Packages.google-music: log https://hastebin.com/raw/tasesugobu <https://hastebin.com/raw/tasesugobu>
- python37Packages.graphene: log https://hastebin.com/raw/tasesugobu <https://hastebin.com/raw/tasesugobu>
- python37Packages.snapshottest: log https://hastebin.com/raw/tasesugobu <https://hastebin.com/raw/tasesugobu>
- python37Packages.starlette: log https://hastebin.com/raw/tasesugobu <https://hastebin.com/raw/tasesugobu>
- python38Packages.google-music: log https://hastebin.com/raw/tasesugobu <https://hastebin.com/raw/tasesugobu>
- python39Packages.fastdiff: log https://hastebin.com/raw/vanulociqu <https://hastebin.com/raw/vanulociqu>
- python39Packages.graphene: log https://hastebin.com/raw/vanulociqu <https://hastebin.com/raw/vanulociqu>
- python39Packages.snapshottest: log https://hastebin.com/raw/vanulociqu <https://hastebin.com/raw/vanulociqu>

144 packages built:

- apache-airflow (python37Packages.apache-airflow)
- check_systemd
- cura
- datasette (python38Packages.datasette)
- evdevremapkeys
- gns3-gui
- gns3-server
- home-assistant
- hwi (python38Packages.hwi)
- jellyfin-mpv-shim
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- liquidctl (python38Packages.liquidctl)
- luigi
- mnemosyne
- octoprint
- plex-mpv-shim
- python37Packages.PyRMVtransport
- python37Packages.aiosqlite
- python37Packages.alerta-server
- python37Packages.ansible-kernel
- python37Packages.ansible-runner
- python37Packages.backports-datetime-fromisoformat
- python37Packages.bitbox02
- python37Packages.clldutils
- python37Packages.csvw
- python37Packages.databases
- python37Packages.datasette
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.graphql-relay
- python37Packages.gtts
- python37Packages.httpx
- python37Packages.hwi
- python37Packages.keepkey_agent
- python37Packages.labelbox
- python37Packages.ledger_agent
- python37Packages.libagent
- python37Packages.liquidctl
- python37Packages.nagiosplugin
- python37Packages.ndjson
- python37Packages.noiseprotocol
- python37Packages.orm
- python37Packages.pgpy
- python37Packages.phonemizer
- python37Packages.pytest-cache
- python37Packages.pytest-cov
- python37Packages.pytest-runner
- python37Packages.pytest-snapshot
- python37Packages.pytest-xdist
- python37Packages.python-daemon
- python37Packages.rfc3986
- python37Packages.rpy2
- python37Packages.salmon-mail
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.segments
- python37Packages.sentry-sdk
- python37Packages.setuptools-scm
- python37Packages.toggl-cli
- python37Packages.trezor_agent
- python37Packages.twine
- python37Packages.typesystem
- python37Packages.wasmer (python38Packages.wasmer ,python39Packages.wasmer)
- python38Packages.PyRMVtransport
- python38Packages.aiosqlite
- python38Packages.alerta-server
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.backports-datetime-fromisoformat
- python38Packages.bitbox02
- python38Packages.clldutils
- python38Packages.csvw
- python38Packages.databases
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.graphql-relay
- python38Packages.gtts
- python38Packages.httpx
- python38Packages.labelbox
- python38Packages.libagent
- python38Packages.nagiosplugin
- python38Packages.ndjson
- python38Packages.noiseprotocol
- python38Packages.orm
- python38Packages.pgpy
- python38Packages.phonemizer
- python38Packages.pytest-cache
- python38Packages.pytest-cov
- python38Packages.pytest-runner
- python38Packages.pytest-snapshot
- python38Packages.pytest-xdist
- python38Packages.python-daemon
- python38Packages.rfc3986
- python38Packages.rpy2
- python38Packages.salmon-mail
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.segments
- python38Packages.sentry-sdk
- python38Packages.setuptools-scm
- python38Packages.snapshottest
- python38Packages.starlette
- python38Packages.toggl-cli
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.twine
- python38Packages.typesystem
- python39Packages.aiosqlite
- python39Packages.alerta-server
- python39Packages.backports-datetime-fromisoformat
- python39Packages.bitbox02
- python39Packages.clldutils
- python39Packages.csvw
- python39Packages.graphql-relay
- python39Packages.liquidctl
- python39Packages.noiseprotocol
- python39Packages.pgpy
- python39Packages.phonemizer
- python39Packages.pytest-cache
- python39Packages.pytest-cov
- python39Packages.pytest-runner
- python39Packages.pytest-snapshot
- python39Packages.pytest-xdist
- python39Packages.rfc3986
- python39Packages.segments
- python39Packages.sentry-sdk
- python39Packages.setuptools-scm
- python39Packages.typesystem
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- steamcontroller
- sublime-music
- tribler
