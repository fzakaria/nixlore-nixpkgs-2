From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Wed, 06 Jan 2021 08:59:10 +0000
Message-ID: <108378.c755173705@nixpkgs.nixlore.dev>
In-Reply-To: <108378@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#issuecomment-755173705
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

  20 packages failed to build and are new build failures:

- google-music-scripts: log was empty
- python37Packages.fastapi: log was empty
- python37Packages.fastdiff: log was empty
- python37Packages.google-music: log was empty
- python37Packages.graphene: log was empty
- python37Packages.labelbox: log https://hastebin.com/raw/yujibifeni <https://hastebin.com/raw/yujibifeni>
- python37Packages.salmon-mail: log https://hastebin.com/raw/gofojosika <https://hastebin.com/raw/gofojosika>
- python37Packages.sanic-auth: log https://hastebin.com/raw/gowobenaqi <https://hastebin.com/raw/gowobenaqi>
- python37Packages.snapshottest: log https://hastebin.com/raw/gowobenaqi <https://hastebin.com/raw/gowobenaqi>
- python37Packages.starlette: log https://hastebin.com/raw/gowobenaqi <https://hastebin.com/raw/gowobenaqi>
- python37Packages.wasmer: log https://hastebin.com/raw/uruxekakoz <https://hastebin.com/raw/uruxekakoz>
- python38Packages.google-music: log https://hastebin.com/raw/uruxekakoz <https://hastebin.com/raw/uruxekakoz>
- python38Packages.labelbox: log https://hastebin.com/raw/exatirizuv <https://hastebin.com/raw/exatirizuv>
- python38Packages.salmon-mail: log https://hastebin.com/raw/eyuhocuxig <https://hastebin.com/raw/eyuhocuxig>
- python38Packages.sanic-auth: log https://hastebin.com/raw/ikosuxupij <https://hastebin.com/raw/ikosuxupij>
- python39Packages.fastdiff: log https://hastebin.com/raw/ikosuxupij <https://hastebin.com/raw/ikosuxupij>
- python39Packages.graphene: log https://hastebin.com/raw/ikosuxupij <https://hastebin.com/raw/ikosuxupij>
- python39Packages.snapshottest: log https://hastebin.com/raw/ikosuxupij <https://hastebin.com/raw/ikosuxupij>
- python39Packages.wasmer: log https://hastebin.com/raw/lefajebano <https://hastebin.com/raw/lefajebano>
- tts: log https://hastebin.com/raw/lefajebano <https://hastebin.com/raw/lefajebano>

133 packages built:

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
- python37Packages.sanic
- python37Packages.segments
- python37Packages.sentry-sdk
- python37Packages.setuptools-scm
- python37Packages.toggl-cli
- python37Packages.trezor_agent
- python37Packages.twine
- python37Packages.typesystem
- python38Packages.PyRMVtransport
- python38Packages.aiosqlite
- python38Packages.alerta-server
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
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
- python38Packages.sanic
- python38Packages.segments
- python38Packages.sentry-sdk
- python38Packages.setuptools-scm
- python38Packages.snapshottest
- python38Packages.starlette
- python38Packages.toggl-cli
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.twine
- python38Packages.typesystem
- python38Packages.wasmer
- python39Packages.aiosqlite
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

evdevremapkeys:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

ledger_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

liquidctl:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.ledger_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.liquidctl:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.sentry-sdk:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.sentry-sdk:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.liquidctl:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
