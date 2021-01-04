From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Mon, 04 Jan 2021 11:33:45 +0000
Message-ID: <108378.c753924439@nixpkgs.nixlore.dev>
In-Reply-To: <108378@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#issuecomment-753924439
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

82 packages built:

- hwi (python38Packages.hwi)
- jellyfin-mpv-shim
- keepkey_agent (python38Packages.keepkey_agent)
- liquidctl (python38Packages.liquidctl)
- plex-mpv-shim
- python37Packages.aiosqlite
- python37Packages.bitbox02
- python37Packages.databases
- python37Packages.fastapi
- python37Packages.fastdiff
- python37Packages.graphene
- python37Packages.graphql-relay
- python37Packages.hwi
- python37Packages.keepkey_agent
- python37Packages.liquidctl
- python37Packages.noiseprotocol
- python37Packages.orm
- python37Packages.pgpy
- python37Packages.pytest-cache
- python37Packages.pytest-cov
- python37Packages.pytest-runner
- python37Packages.pytest-snapshot
- python37Packages.pytest-xdist
- python37Packages.rpy2
- python37Packages.setuptools-scm
- python37Packages.snapshottest
- python37Packages.starlette
- python37Packages.trezor_agent
- python37Packages.typesystem
- python37Packages.wasmer
- python38Packages.aiosqlite
- python38Packages.bitbox02
- python38Packages.databases
- python38Packages.fastapi
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.graphql-relay
- python38Packages.noiseprotocol
- python38Packages.orm
- python38Packages.pgpy
- python38Packages.pytest-cache
- python38Packages.pytest-cov
- python38Packages.pytest-runner
- python38Packages.pytest-snapshot
- python38Packages.pytest-xdist
- python38Packages.rpy2
- python38Packages.setuptools-scm
- python38Packages.snapshottest
- python38Packages.starlette
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.typesystem
- python38Packages.wasmer
- python39Packages.aiosqlite
- python39Packages.bitbox02
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.graphql-relay
- python39Packages.liquidctl
- python39Packages.noiseprotocol
- python39Packages.pgpy
- python39Packages.pytest-cache
- python39Packages.pytest-cov
- python39Packages.pytest-runner
- python39Packages.pytest-snapshot
- python39Packages.pytest-xdist
- python39Packages.setuptools-scm
- python39Packages.snapshottest
- python39Packages.typesystem
- python39Packages.wasmer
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

liquidctl:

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

python39Packages.liquidctl:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
