From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bleach: 3.3.0 -> 3.3.1
Date: Wed, 11 Aug 2021 23:13:26 +0000
Message-ID: <132344.c897221325@nixpkgs.nixlore.dev>
In-Reply-To: <132344@nixpkgs.nixlore.dev>
References: <132344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132344#issuecomment-897221325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 132344` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.skein
- python39Packages.skein

  14 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- cq-editor: log was empty
- python38Packages.apache-airflow: log was empty
- python38Packages.ipydatawidgets: log was empty
- python38Packages.jupyterlab-git: log was empty
- python38Packages.nbdime: log was empty
- python38Packages.robotframework-tools: log was empty
- python38Packages.toggl-cli: log was empty
- python39Packages.apache-airflow: log was empty
- python39Packages.ipydatawidgets: log was empty
- python39Packages.jupyterlab-git: log was empty
- python39Packages.nbdime: log was empty
- python39Packages.robotframework-tools: log was empty
- python39Packages.toggl-cli: log was empty

  2 packages failed to build and are new build failures:

- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty

173 packages built:

- banking
- check_systemd
- evdevremapkeys
- home-assistant
- ihaskell
- isso
- jupyter
- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- luigi
- mailman-web (python39Packages.mailman-web)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- mnemosyne
- opsdroid
- python38Packages.Nikola
- python38Packages.Pweave
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.batchspawner
- python38Packages.bleach
- python38Packages.cufflinks
- python38Packages.datashader
- python38Packages.dockerspawner
- python38Packages.fints
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyter_server
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.keepkey_agent
- python38Packages.kmapper
- python38Packages.ledger_agent
- python38Packages.libagent
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.mailman-web
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.nagiosplugin
- python38Packages.nbclassic
- python38Packages.nbclient
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.ndjson
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.opensimplex
- python38Packages.papermill
- python38Packages.phik
- python38Packages.postorius
- python38Packages.pypiserver
- python38Packages.python-daemon
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.readme
- python38Packages.readme_renderer
- python38Packages.restview
- python38Packages.salmon-mail
- python38Packages.scikit-tda
- python38Packages.spyder
- python38Packages.stytra
- python38Packages.trezor_agent
- python38Packages.twine
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.batchspawner
- python39Packages.bleach
- python39Packages.cufflinks
- python39Packages.datashader
- python39Packages.dockerspawner
- python39Packages.fints
- python39Packages.gtts
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.libagent
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.nagiosplugin
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.ndjson
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.opensimplex
- python39Packages.papermill
- python39Packages.phik
- python39Packages.postorius
- python39Packages.pypiserver
- python39Packages.python-daemon
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.readme
- python39Packages.readme_renderer
- python39Packages.restview
- python39Packages.salmon-mail
- python39Packages.scikit-tda
- python39Packages.stytra
- trezor_agent (python39Packages.trezor_agent)
- twine (python39Packages.twine)
- python39Packages.vega
- python39Packages.widgetsnbextension
- python39Packages.zetup
- sage
- sageWithDoc
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- sublime-music
- wlc
- zerobin
