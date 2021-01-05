From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Tue, 05 Jan 2021 23:16:43 +0000
Message-ID: <108378.c754959055@nixpkgs.nixlore.dev>
In-Reply-To: <108378@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#issuecomment-754959055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108378` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- jellyfin-mpv-shim
- pepper
- python37Packages.pytest-quickcheck
- python38Packages.pytest-quickcheck
- python39Packages.databases
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.fastapi
- python39Packages.orm
- python39Packages.pytest-quickcheck
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.starlette
- sublime-music

  24 packages failed to build:

- gnomecast
- liquidctl (python38Packages.liquidctl)
- mnemosyne
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.fastapi
- python37Packages.fastdiff
- python37Packages.graphene
- python37Packages.liquidctl
- python37Packages.pyatv
- python37Packages.sanic-auth
- python37Packages.snapshottest
- python37Packages.starlette
- python37Packages.wasmer
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.pyatv
- python38Packages.sanic-auth
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.liquidctl
- python39Packages.pyatv
- python39Packages.snapshottest
- python39Packages.wasmer

  113 packages built:

- catt
- flexget
- home-assistant-cli
- hwi (python38Packages.hwi)
- keepkey_agent (python38Packages.keepkey_agent)
- mkchromecast
- octoprint
- plex-mpv-shim
- python37Packages.HAP-python
- python37Packages.PyChromecast
- python37Packages.WSME
- python37Packages.aioesphomeapi
- python37Packages.aiosqlite
- python37Packages.alerta-server
- python37Packages.bitbox02
- python37Packages.cherrypy
- python37Packages.databases
- python37Packages.graphql-relay
- python37Packages.hwi
- python37Packages.keepkey_agent
- python37Packages.netdisco
- python37Packages.noiseprotocol
- python37Packages.openwebifpy
- python37Packages.orm
- python37Packages.pgpy
- python37Packages.pyalgotrade
- python37Packages.pytest-cache
- python37Packages.pytest-cov
- python37Packages.pytest-runner
- python37Packages.pytest-snapshot
- python37Packages.pytest-xdist
- python37Packages.python-miio
- python37Packages.rpy2
- python37Packages.sanic
- python37Packages.sentry-sdk
- python37Packages.setuptools-scm
- python37Packages.trezor_agent
- python37Packages.typesystem
- python37Packages.ws4py
- python37Packages.zerobin
- python37Packages.zeroconf
- python38Packages.HAP-python
- python38Packages.PyChromecast
- python38Packages.WSME
- python38Packages.aioesphomeapi
- python38Packages.aiosqlite
- python38Packages.alerta-server
- python38Packages.bitbox02
- python38Packages.cherrypy
- python38Packages.databases
- python38Packages.fastapi
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.graphql-relay
- python38Packages.netdisco
- python38Packages.noiseprotocol
- python38Packages.openwebifpy
- python38Packages.orm
- python38Packages.pgpy
- python38Packages.pyalgotrade
- python38Packages.pytest-cache
- python38Packages.pytest-cov
- python38Packages.pytest-runner
- python38Packages.pytest-snapshot
- python38Packages.pytest-xdist
- python38Packages.python-miio
- python38Packages.rpy2
- python38Packages.sanic
- python38Packages.sentry-sdk
- python38Packages.setuptools-scm
- python38Packages.snapshottest
- python38Packages.starlette
- trezor_agent (python38Packages.trezor_agent)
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
- python39Packages.keepkey_agent
- python39Packages.netdisco
- python39Packages.noiseprotocol
- python39Packages.openwebifpy
- python39Packages.pgpy
- python39Packages.pyalgotrade
- python39Packages.pytest-cache
- python39Packages.pytest-cov
- python39Packages.pytest-runner
- python39Packages.pytest-snapshot
- python39Packages.pytest-xdist
- python39Packages.python-miio
- python39Packages.setuptools-scm
- python39Packages.trezor_agent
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
