From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] cleanups, various add import check, remove unused input
Date: Wed, 17 Feb 2021 06:56:25 +0000
Message-ID: <113345.c780349072@nixpkgs.nixlore.dev>
In-Reply-To: <113345@nixpkgs.nixlore.dev>
References: <113345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113345#issuecomment-780349072
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113345` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis

  48 packages failed to build:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- datasette (python38Packages.datasette)
- devpi-client
- devpi-server
- python37Packages.PyRMVtransport
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-ui
- python37Packages.cornice
- python37Packages.datasette
- python37Packages.deform
- python37Packages.hupper
- python37Packages.pypugjs
- python37Packages.pyramid
- python37Packages.pyramid_beaker
- python37Packages.pyramid_chameleon
- python37Packages.pyramid_exclog
- python37Packages.pyramid_hawkauth
- python37Packages.pyramid_jinja2
- python37Packages.pyramid_mako
- python37Packages.pyramid_multiauth
- python38Packages.PyRMVtransport
- python38Packages.cornice
- python38Packages.deform
- python38Packages.hupper
- python38Packages.pypugjs
- python38Packages.pyramid
- python38Packages.pyramid_beaker
- python38Packages.pyramid_chameleon
- python38Packages.pyramid_exclog
- python38Packages.pyramid_hawkauth
- python38Packages.pyramid_jinja2
- python38Packages.pyramid_mako
- python38Packages.pyramid_multiauth
- python39Packages.cornice
- python39Packages.deform
- python39Packages.hupper
- python39Packages.pypugjs
- python39Packages.pyramid
- python39Packages.pyramid_beaker
- python39Packages.pyramid_chameleon
- python39Packages.pyramid_exclog
- python39Packages.pyramid_hawkauth
- python39Packages.pyramid_jinja2
- python39Packages.pyramid_mako
- python39Packages.pyramid_multiauth

  65 packages built:

- aws-adfs (python38Packages.aws-adfs)
- blackmagic
- cq-editor
- gen-oath-safe
- pubs
- python37Packages.aiorun
- python37Packages.asyncpg
- python37Packages.aws-adfs
- python37Packages.databases
- python37Packages.easywatch
- python37Packages.fastapi
- python37Packages.fido2
- python37Packages.lektor
- python37Packages.orm
- python37Packages.pyfakefs
- python37Packages.pytest-watch
- python37Packages.pyu2f
- python37Packages.qiskit
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ignis
- python37Packages.slack-sdk
- python37Packages.solo-python
- python37Packages.spyder-kernels_0_5
- python37Packages.spyder_3
- python37Packages.starlette
- python37Packages.staticjinja
- python38Packages.aiorun
- python38Packages.asyncpg
- python38Packages.databases
- python38Packages.easywatch
- python38Packages.fastapi
- python38Packages.fido2
- python38Packages.lektor
- python38Packages.orm
- python38Packages.pyfakefs
- python38Packages.pytest-watch
- python38Packages.pyu2f
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.slack-sdk
- python38Packages.solo-python
- python38Packages.spyder-kernels_0_5
- python38Packages.spyder_3
- python38Packages.starlette
- staticjinja (python38Packages.staticjinja)
- python39Packages.aiorun
- python39Packages.asyncpg
- python39Packages.aws-adfs
- python39Packages.databases
- python39Packages.easywatch
- python39Packages.fido2
- python39Packages.lektor
- python39Packages.orm
- python39Packages.pyfakefs
- python39Packages.pytest-watch
- python39Packages.pyu2f
- python39Packages.slack-sdk
- python39Packages.solo-python
- python39Packages.spyder-kernels_0_5
- python39Packages.starlette
- sourcehut.listssrht
- yubikey-manager
- yubikey-manager-qt
- yubioath-desktop
