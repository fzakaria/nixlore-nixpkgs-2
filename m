From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring: 23.4.0 -> 23.5.0
Date: Wed, 12 Jan 2022 11:50:52 +0000
Message-ID: <153187.c1010965532@nixpkgs.nixlore.dev>
In-Reply-To: <153187@nixpkgs.nixlore.dev>
References: <153187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153187#issuecomment-1010965532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 153187` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- bonfire
- cq-editor
- nagstamon
- python38Packages.spyder
- python38Packages.tvdb_api
- python39Packages.tvdb_api
- tvnamer
- wapiti

  3 packages failed to build and already failed to build on hydra master:

- apache-airflow: plain log <https://termbin.com/gsmc9>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/a8b280fc02b7d30e0a181df43497c005/raw/index.html>
- home-assistant: log was empty
- python39Packages.jedi-language-server: log was empty

  5 packages failed to build and are new build failures:

- (python39Packages.apache-airflow): log was empty
- python38Packages.apache-airflow: log was empty
- python38Packages.jedi-language-server: log was empty
- python38Packages.pysychonaut: log was empty
- python38Packages.requests-cache: log was empty

162 packages built:

- aws-google-auth
- awslimitchecker
- backintime (backintime-qt)
- backintime-common
- breezy (python39Packages.breezy)
- cabal2nix
- check_systemd
- chia
- cmake-language-server
- coursera-dl
- cryptop
- cura
- dep2nix
- devpi-client
- evdevremapkeys
- flatpak-builder
- gajim
- haskellPackages.cabal2nix-unstable
- hydra-unstable
- i3pystatus
- ioccheck
- jira-cli
- jrnl
- keepkey_agent (python39Packages.keepkey_agent)
- ledger-autosync
- ledger_agent (python39Packages.ledger_agent)
- lexicon
- luigi
- lutris
- lutris-free
- lutris-unwrapped
- maestral (python39Packages.maestral)
- maestral-gui
- mirage-im
- mnamer
- mnemosyne
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- numberstation
- onlykey-agent
- pantalaimon
- pantalaimon-headless
- pferd
- pgcli (python39Packages.pgcli)
- poetry2conda (python39Packages.poetry2conda)
- protonvpn-gui
- python38Packages.aioeafm
- python38Packages.aiogithubapi
- python38Packages.aiomodernforms
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.aria2p
- python38Packages.astroquery
- python38Packages.backoff
- python38Packages.breezy
- python38Packages.browser-cookie3
- python38Packages.bugwarrior
- python38Packages.censys
- python38Packages.check-manifest
- python38Packages.geocachingapi
- python38Packages.gtts
- python38Packages.hypothesis-auto
- python38Packages.jira
- python38Packages.karton-mwdb-reporter
- python38Packages.keepkey_agent
- python38Packages.keyring
- python38Packages.keyrings-cryptfile
- python38Packages.launchpadlib
- python38Packages.ledger_agent
- python38Packages.libagent
- python38Packages.maestral
- python38Packages.mwdblib
- python38Packages.myfitnesspal
- python38Packages.nagiosplugin
- python38Packages.ndjson
- python38Packages.ofxclient
- python38Packages.pgcli
- python38Packages.plyer
- python38Packages.poetry
- python38Packages.poetry2conda
- python38Packages.protonvpn-nm-lib
- python38Packages.pyairnow
- python38Packages.pyicloud
- python38Packages.pyiqvia
- python38Packages.pyopenuv
- python38Packages.pypiserver
- python38Packages.pyprosegur
- python38Packages.pysnow
- python38Packages.python-daemon
- python38Packages.python-miio
- python38Packages.salmon-mail
- python38Packages.simplisafe-python
- python38Packages.tesla-wall-connector
- python38Packages.teslajsonpy
- python38Packages.toggl-cli
- python38Packages.toonapi
- python38Packages.trezor_agent
- python38Packages.twine
- python38Packages.url-normalize
- python38Packages.velbus-aio
- python38Packages.versionfinder
- python38Packages.wled
- python38Packages.yalesmartalarmclient
- python39Packages.aioeafm
- python39Packages.aiogithubapi
- python39Packages.aiomodernforms
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.aria2p
- python39Packages.astroquery
- python39Packages.backoff
- python39Packages.browser-cookie3
- python39Packages.bugwarrior
- python39Packages.censys
- python39Packages.check-manifest
- python39Packages.geocachingapi
- python39Packages.gtts
- python39Packages.hypothesis-auto
- python39Packages.jira
- python39Packages.karton-mwdb-reporter
- python39Packages.keyring
- python39Packages.keyrings-cryptfile
- python39Packages.launchpadlib
- python39Packages.libagent
- python39Packages.mwdblib
- python39Packages.myfitnesspal
- python39Packages.nagiosplugin
- python39Packages.ndjson
- python39Packages.ofxclient
- python39Packages.plyer
- python39Packages.poetry
- python39Packages.protonvpn-nm-lib
- python39Packages.pyairnow
- python39Packages.pyicloud
- python39Packages.pyiqvia
- python39Packages.pyopenuv
- python39Packages.pypiserver
- python39Packages.pyprosegur
- python39Packages.pysnow
- python39Packages.pysychonaut
- python39Packages.python-daemon
- python39Packages.python-miio
- python39Packages.requests-cache
- python39Packages.salmon-mail
- python39Packages.simplisafe-python
- python39Packages.tesla-wall-connector
- python39Packages.teslajsonpy
- python39Packages.toggl-cli
- python39Packages.toonapi
- trezor_agent (python39Packages.trezor_agent)
- twine (python39Packages.twine)
- python39Packages.url-normalize
- python39Packages.velbus-aio
- python39Packages.versionfinder
- python39Packages.wled
- python39Packages.yalesmartalarmclient
- sublime-music
- theharvester
- urlwatch
- vcstool
- wlc
