From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.gevent: 20.5.2 -> 20.9.0
Date: Fri, 23 Oct 2020 03:21:54 +0000
Message-ID: <101440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101440
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`gevent` now requires version 0.4.17 of greenlet, so I've updated that as well.

All packages broken seem to be unrelated to this change, as hydra marked them as failing as well.

Result of `nixpkgs-review pr 101440` [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python27Packages.sipsimple
- python27Packages.zake
- python37Packages.qasm2image
- python37Packages.zake
- python38Packages.qasm2image
- python38Packages.zake
- rabbitvcs

  13 packages failed to build:

- babashka
- clj-kondo
- graalvm8
- jvmci8
- patroni
- python27Packages.cassandra-driver
- python27Packages.gipc
- python27Packages.locustio
- python37Packages.cassandra-driver
- python37Packages.gipc
- python37Packages.locustio
- python38Packages.cassandra-driver
- python38Packages.gipc

  168 packages built:

- appdaemon
- azure-cli
- breezy (python38Packages.breezy)
- buku
- cabal2nix
- dep2nix
- devpi-client
- dune-release
- eolie
- errbot
- flatpak-builder
- gdbgui
- gitAndTools.git-cinnabar
- gitAndTools.git-fast-export
- gitAndTools.git-remote-hg
- gnvim
- haskell-language-server
- hound
- http-prompt
- httpie
- hydra-unstable
- klaus (python38Packages.klaus)
- klipper
- lexicon
- mbed-cli
- mercurial (python38Packages.mercurial)
- mercurialFull
- mercurial_4
- mx
- nbstripout
- neovim
- neovim-qt
- neovim-remote
- nix-prefetch-bzr
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-update-source
- nvchecker (python38Packages.nvchecker)
- papis (python38Packages.papis)
- powerline (python38Packages.powerline)
- python27Packages.aioeventlet
- python27Packages.dulwich
- python27Packages.eventlet
- python27Packages.eventlib
- python27Packages.flask-sockets
- python27Packages.gevent
- python27Packages.gevent-socketio
- python27Packages.gevent-websocket
- python27Packages.geventhttpclient
- python27Packages.greenlet
- python27Packages.grequests
- python27Packages.hg-git
- python27Packages.kazoo
- python27Packages.meinheld
- python27Packages.msrplib
- python27Packages.mwlib
- python27Packages.mwlib-rl
- python27Packages.opentracing
- python27Packages.pyfxa
- python27Packages.pynvim
- python27Packages.pytest-twisted
- python27Packages.ruffus
- python27Packages.xcaplib
- python27Packages.zerorpc
- python37Packages.bpython
- python37Packages.breezy
- python37Packages.check-manifest
- python37Packages.debugpy
- python37Packages.duecredit
- python37Packages.dulwich
- python37Packages.eventlet
- python37Packages.flask-common
- python37Packages.flask-socketio
- python37Packages.flask-sockets
- python37Packages.gevent
- python37Packages.gevent-socketio
- python37Packages.gevent-websocket
- python37Packages.geventhttpclient
- python37Packages.graphql-core
- python37Packages.graphql-server-core
- python37Packages.greenlet
- python37Packages.grequests
- python37Packages.habanero
- python37Packages.hglib
- python37Packages.httpbin
- python37Packages.kazoo
- python37Packages.klaus
- python37Packages.knack
- python37Packages.meinheld
- python37Packages.mercurial
- python37Packages.nvchecker
- python37Packages.opentracing
- python37Packages.papis
- python37Packages.powerline
- python37Packages.promise
- python37Packages.pyalgotrade
- python37Packages.pyfxa
- python37Packages.pynvim
- python37Packages.pytest-httpbin
- python37Packages.pytest-twisted
- python37Packages.python-engineio
- python37Packages.python-socketio
- python37Packages.qiskit
- python37Packages.qiskit-ibmq-provider
- python37Packages.ruffus
- python37Packages.runway-python
- python37Packages.scrapy
- python37Packages.scrapy-deltafetch
- python37Packages.scrapy-fake-useragent
- python37Packages.scrapy-splash
- python37Packages.vcrpy
- python37Packages.ws4py
- python37Packages.zerorpc
- python38Packages.bpython
- python38Packages.check-manifest
- python38Packages.debugpy
- python38Packages.duecredit
- python38Packages.dulwich
- python38Packages.eventlet
- python38Packages.flask-common
- python38Packages.flask-socketio
- python38Packages.flask-sockets
- python38Packages.gevent
- python38Packages.gevent-socketio
- python38Packages.gevent-websocket
- python38Packages.geventhttpclient
- python38Packages.graphql-core
- python38Packages.graphql-server-core
- python38Packages.greenlet
- python38Packages.grequests
- python38Packages.habanero
- python38Packages.hglib
- python38Packages.httpbin
- python38Packages.kazoo
- python38Packages.knack
- python38Packages.meinheld
- python38Packages.opentracing
- python38Packages.promise
- python38Packages.pyalgotrade
- python38Packages.pyfxa
- python38Packages.pynvim
- python38Packages.pytest-httpbin
- python38Packages.pytest-twisted
- python38Packages.python-engineio
- python38Packages.python-socketio
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.ruffus
- python38Packages.runway-python
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python38Packages.vcrpy
- python38Packages.ws4py
- python38Packages.zerorpc
- reno
- searx
- sourcehut.hgsrht
- termpdfpy
- theharvester
- tortoisehg
- vcstool
- vimPlugins.sved
- wal_e
- xandikos
- zeronet
- zk-shell

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101440
base-commit: f2358204b1a66e79fc9306863fd4f832b7b1d990
