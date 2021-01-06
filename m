From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Wed, 06 Jan 2021 00:54:21 +0000
Message-ID: <108378.c754994585@nixpkgs.nixlore.dev>
In-Reply-To: <108378@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#issuecomment-754994585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108378` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

102 packages marked as broken and skipped:

- apache-airflow
- datasette
- gnomecast
- google-music-scripts
- home-assistant
- keepkey_agent
- ledger_agent
- luigi
- mnemosyne
- octoprint
- pepper
- python37Packages.PyRMVtransport
- python37Packages.alerta-server
- python37Packages.ansible-kernel
- python37Packages.ansible-runner
- python37Packages.apache-airflow
- python37Packages.clldutils
- python37Packages.csvw
- python37Packages.datasette
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.fastapi
- python37Packages.google-music
- python37Packages.gtts
- python37Packages.httpx
- python37Packages.keepkey_agent
- python37Packages.ledger_agent
- python37Packages.libagent
- python37Packages.nagiosplugin
- python37Packages.ndjson
- python37Packages.phonemizer
- python37Packages.pytest-quickcheck
- python37Packages.python-daemon
- python37Packages.rfc3986
- python37Packages.salmon-mail
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.segments
- python37Packages.sentry-sdk
- python37Packages.trezor_agent
- python37Packages.twine
- python38Packages.PyRMVtransport
- python38Packages.alerta-server
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.clldutils
- python38Packages.csvw
- python38Packages.datasette
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.google-music
- python38Packages.gtts
- python38Packages.httpx
- python38Packages.keepkey_agent
- python38Packages.ledger_agent
- python38Packages.libagent
- python38Packages.nagiosplugin
- python38Packages.ndjson
- python38Packages.phonemizer
- python38Packages.pytest-quickcheck
- python38Packages.python-daemon
- python38Packages.rfc3986
- python38Packages.salmon-mail
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.segments
- python38Packages.sentry-sdk
- python38Packages.trezor_agent
- python38Packages.twine
- python39Packages.PyRMVtransport
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.clldutils
- python39Packages.csvw
- python39Packages.databases
- python39Packages.datasette
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.fastapi
- python39Packages.google-music
- python39Packages.gtts
- python39Packages.httpx
- python39Packages.keepkey_agent
- python39Packages.ledger_agent
- python39Packages.libagent
- python39Packages.nagiosplugin
- python39Packages.ndjson
- python39Packages.orm
- python39Packages.phonemizer
- python39Packages.pytest-quickcheck
- python39Packages.python-daemon
- python39Packages.rfc3986
- python39Packages.salmon-mail
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.segments
- python39Packages.starlette
- python39Packages.trezor_agent
- python39Packages.twine
- trezor_agent
- tts

  9 packages failed to build and are new build failures:

- python37Packages.fastdiff: log was empty
- python37Packages.graphene: log was empty
- python37Packages.snapshottest: log was empty
- python37Packages.starlette: log was empty
- python37Packages.wasmer: log https://hastebin.com/raw/najuhifoqi <https://hastebin.com/raw/najuhifoqi>
- python39Packages.fastdiff: log https://hastebin.com/raw/najuhifoqi <https://hastebin.com/raw/najuhifoqi>
- python39Packages.graphene: log https://hastebin.com/raw/najuhifoqi <https://hastebin.com/raw/najuhifoqi>
- python39Packages.snapshottest: log https://hastebin.com/raw/najuhifoqi <https://hastebin.com/raw/najuhifoqi>
- python39Packages.wasmer: log https://hastebin.com/raw/afusobigis <https://hastebin.com/raw/afusobigis>

102 packages built:

- catt
- flexget
- home-assistant-cli
- hwi (python38Packages.hwi)
- mkchromecast
- plex-mpv-shim
- python37Packages.HAP-python
- python37Packages.PyChromecast
- python37Packages.WSME
- python37Packages.aioesphomeapi
- python37Packages.aiosqlite
- python37Packages.bitbox02
- python37Packages.cherrypy
- python37Packages.databases
- python37Packages.graphql-relay
- python37Packages.hwi
- python37Packages.netdisco
- python37Packages.noiseprotocol
- python37Packages.openwebifpy
- python37Packages.orm
- python37Packages.pgpy
- python37Packages.pyalgotrade
- python37Packages.pyatv
- python37Packages.pytest-cache
- python37Packages.pytest-cov
- python37Packages.pytest-runner
- python37Packages.pytest-snapshot
- python37Packages.pytest-xdist
- python37Packages.python-miio
- python37Packages.rpy2
- python37Packages.setuptools-scm
- python37Packages.typesystem
- python37Packages.ws4py
- python37Packages.zerobin
- python37Packages.zeroconf
- python38Packages.HAP-python
- python38Packages.PyChromecast
- python38Packages.WSME
- python38Packages.aioesphomeapi
- python38Packages.aiosqlite
- python38Packages.bitbox02
- python38Packages.cherrypy
- python38Packages.databases
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.graphql-relay
- python38Packages.netdisco
- python38Packages.noiseprotocol
- python38Packages.openwebifpy
- python38Packages.orm
- python38Packages.pgpy
- python38Packages.pyalgotrade
- python38Packages.pyatv
- python38Packages.pytest-cache
- python38Packages.pytest-cov
- python38Packages.pytest-runner
- python38Packages.pytest-snapshot
- python38Packages.pytest-xdist
- python38Packages.python-miio
- python38Packages.rpy2
- python38Packages.setuptools-scm
- python38Packages.snapshottest
- python38Packages.starlette
- python38Packages.typesystem
- python38Packages.wasmer
- python38Packages.ws4py
- python38Packages.zerobin
- python38Packages.zeroconf
- python39Packages.HAP-python
- python39Packages.PyChromecast
- python39Packages.aioesphomeapi
- python39Packages.aiosqlite
- python39Packages.bitbox02
- python39Packages.cherrypy
- python39Packages.graphql-relay
- python39Packages.netdisco
- python39Packages.noiseprotocol
- python39Packages.openwebifpy
- python39Packages.pgpy
- python39Packages.pyalgotrade
- python39Packages.pyatv
- python39Packages.pytest-cache
- python39Packages.pytest-cov
- python39Packages.pytest-runner
- python39Packages.pytest-snapshot
- python39Packages.pytest-xdist
- python39Packages.python-miio
- python39Packages.setuptools-scm
- python39Packages.typesystem
- python39Packages.ws4py
- python39Packages.zerobin
- python39Packages.zeroconf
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.PyChromecast:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.PyChromecast:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.PyChromecast:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

Build failures where fixed two force pushes ago.
