From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.autobahn: adopt, populate passthru.extras-require
Date: Mon, 09 May 2022 13:50:21 +0000
Message-ID: <172113.c1121129065@nixpkgs.nixlore.dev>
In-Reply-To: <172113@nixpkgs.nixlore.dev>
References: <172113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172113#issuecomment-1121129065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 172113` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  37 packages failed to build and already failed to build on hydra master:

- alerta-server: log was empty
- cura: log was empty
- gns3-gui: log was empty
- gns3-server: log was empty
- home-assistant-component-tests.sentry: log was empty
- moodle-dl: log was empty
- moz-phab: log was empty
- napalm: log was empty
- netbox: log was empty
- octoprint: log was empty
- odoo: log was empty
- openai: log was empty
- privacyidea: log was empty
- python310Packages.augmax: log was empty
- python310Packages.einops: log was empty
- python310Packages.ldaptor: log was empty
- python310Packages.mailman: log was empty
- python310Packages.mailman-hyperkitty: log was empty
- python310Packages.napalm: log was empty
- python310Packages.napalm-hp-procurve: log was empty
- python310Packages.privacyidea-ldap-proxy: log was empty
- python310Packages.trytond: log was empty
- python39Packages.django-rq: log was empty
- python39Packages.ldaptor: log was empty
- python39Packages.napalm: log was empty
- python39Packages.napalm-hp-procurve: log was empty
- python39Packages.privacyidea-ldap-proxy: log was empty
- python39Packages.sentry-sdk: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-loggers: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.textacy: log was empty
- trytond: log was empty
- python39Packages.wandb: log was empty
- skytemple: log was empty
- tribler: log was empty
- zeroc-ice-cpp11: log was empty

  3 packages failed to build and are new build failures:

- (python39Packages.openai): log was empty
- (python39Packages.trytond): log was empty
- wolfram-notebook: log was empty

142 packages built:

- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- buildbot-worker (python39Packages.buildbot-worker)
- chia
- datadog-agent
- datadog-process-agent
- devpi-client
- devpi-server
- dyndnsc
- etebase-server (python39Packages.etebase-server)
- etesync-dav
- gnome-keysign
- gnome-secrets
- grab-site
- home-assistant-component-tests.roomba
- ihaskell
- jupyter
- magic-wormhole (python39Packages.magic-wormhole)
- mailman
- mitmproxy (python39Packages.mitmproxy)
- murmur
- paperless-ngx
- passExtensions.pass-import
- pgadmin4
- python310Packages.Nikola
- python310Packages.amqtt
- python310Packages.ansible-kernel
- python310Packages.argon2-cffi
- python310Packages.autobahn
- python310Packages.batchspawner
- python310Packages.buildbot
- python310Packages.buildbot-full
- python310Packages.buildbot-ui
- python310Packages.buildbot-worker
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.ciscoconfparse
- python310Packages.daphne
- python310Packages.dependency-injector
- python310Packages.dockerspawner
- python310Packages.etebase-server
- python310Packages.fastapi
- python310Packages.flask-security-too
- python310Packages.jupyter
- python310Packages.jupyter-lsp
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyter_server
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_launcher
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.keyrings-cryptfile
- python310Packages.labgrid
- python310Packages.magic-wormhole
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-transit-relay
- python310Packages.mitmproxy
- python310Packages.nbclassic
- python310Packages.nbdime
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notedown
- python310Packages.oauthenticator
- python310Packages.ormar
- python310Packages.passlib
- python310Packages.pg8000
- python310Packages.pykeepass
- python310Packages.pypiserver
- python310Packages.roombapy
- python310Packages.slowapi
- python310Packages.testing-postgresql
- python310Packages.vega
- python310Packages.volvooncall
- python39Packages.Nikola
- python39Packages.amqtt
- python39Packages.ansible-kernel
- python39Packages.argon2-cffi
- python39Packages.augmax
- python39Packages.autobahn
- python39Packages.batchspawner
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.ciscoconfparse
- python39Packages.daphne
- python39Packages.dependency-injector
- python39Packages.dockerspawner
- python39Packages.einops
- python39Packages.elegy
- python39Packages.fastapi
- python39Packages.flask-security-too
- python39Packages.json-logging
- python39Packages.jupyter
- python39Packages.jupyter-lsp
- python39Packages.jupyter-server-mathjax
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab-lsp
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.keyrings-cryptfile
- python39Packages.labgrid
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.magic-wormhole-transit-relay
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.nbclassic
- python39Packages.nbdime
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.ormar
- python39Packages.passlib
- python39Packages.pg8000
- python39Packages.pykeepass
- python39Packages.pypiserver
- python39Packages.roombapy
- python39Packages.slowapi
- python39Packages.testing-postgresql
- python39Packages.treex
- python39Packages.vega
- python39Packages.volvooncall
- qutebrowser
- radicale (radicale3)
- radicale2
- soco-cli
- tahoe-lafs
- theharvester
- zeroc-ice
