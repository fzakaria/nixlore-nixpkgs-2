From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.bleach: add patches for CVE-2021-23980
Date: Mon, 19 Apr 2021 02:37:33 +0000
Message-ID: <119835.c822127135@nixpkgs.nixlore.dev>
In-Reply-To: <119835@nixpkgs.nixlore.dev>
References: <119835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119835#issuecomment-822127135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119835` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

14 packages marked as broken and skipped:

- ihaskell
- python27Packages.robotframework-tools
- python37Packages.Nikola
- python37Packages.intake
- python37Packages.myfitnesspal
- python37Packages.qasm2image
- python37Packages.robotframework-tools
- python37Packages.skein
- python38Packages.Nikola
- python38Packages.intake
- python38Packages.myfitnesspal
- python38Packages.qasm2image
- python38Packages.robotframework-tools
- python38Packages.skein

  2 packages failed to build and are new build failures:

- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty

177 packages built:

- apache-airflow (python37Packages.apache-airflow)
- cq-editor
- evdevremapkeys
- isso
- jupyter
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- luigi
- mailman-web (python38Packages.mailman-web)
- matrix-synapse
- mnemosyne
- pynagsystemd
- python27Packages.bleach
- python27Packages.ipympl
- python27Packages.ipywidgets
- python27Packages.jupyter
- python27Packages.modeled
- python27Packages.moretools
- python27Packages.nbconvert
- python27Packages.nix-kernel
- python27Packages.notebook
- python27Packages.notedown
- python27Packages.readme
- python27Packages.readme_renderer
- python27Packages.restview
- python27Packages.widgetsnbextension
- python27Packages.zetup
- python37Packages.Pweave
- python37Packages.ansible-kernel
- python37Packages.ansible-runner
- python37Packages.batchspawner
- python37Packages.bleach
- python37Packages.colorcet
- python37Packages.cufflinks
- python37Packages.datashader
- python37Packages.dockerspawner
- python37Packages.fints
- python37Packages.gtts
- python37Packages.holoviews
- python37Packages.hvplot
- python37Packages.ipydatawidgets
- python37Packages.ipympl
- python37Packages.ipyvue
- python37Packages.ipyvuetify
- python37Packages.ipywidgets
- python37Packages.jupyter
- python37Packages.jupyter-sphinx
- python37Packages.jupyterhub
- python37Packages.jupyterhub-ldapauthenticator
- python37Packages.jupyterhub-systemdspawner
- python37Packages.jupyterhub-tmpauthenticator
- python37Packages.jupyterlab
- python37Packages.jupyterlab-git
- python37Packages.jupyterlab_launcher
- python37Packages.jupyterlab_server
- python37Packages.keepkey_agent
- python37Packages.kmapper
- python37Packages.ledger_agent
- python37Packages.libagent
- python37Packages.lightparam
- python37Packages.livelossplot
- python37Packages.mailman-web
- python37Packages.modeled
- python37Packages.moretools
- python37Packages.nagiosplugin
- python37Packages.nbclient
- python37Packages.nbconflux
- python37Packages.nbconvert
- python37Packages.nbdime
- python37Packages.nbsmoke
- python37Packages.nbsphinx
- python37Packages.nix-kernel
- python37Packages.notebook
- python37Packages.notedown
- python37Packages.oauthenticator
- python37Packages.papermill
- python37Packages.perfplot
- python37Packages.phik
- python37Packages.postorius
- python37Packages.python-daemon
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-ignis
- python37Packages.qiskit-terra
- python37Packages.readme
- python37Packages.readme_renderer
- python37Packages.restview
- python37Packages.rich
- python37Packages.runway-python
- python37Packages.salmon-mail
- python37Packages.spyder
- python37Packages.spyder_3
- python37Packages.stytra
- python37Packages.toggl-cli
- python37Packages.trezor_agent
- python37Packages.vega
- python37Packages.widgetsnbextension
- python37Packages.zetup
- python38Packages.Pweave
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.batchspawner
- python38Packages.bleach
- python38Packages.colorcet
- python38Packages.cufflinks
- python38Packages.datashader
- python38Packages.dockerspawner
- python38Packages.fints
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.ipydatawidgets
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab-git
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.kmapper
- python38Packages.libagent
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.nagiosplugin
- python38Packages.nbclient
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbdime
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.papermill
- python38Packages.perfplot
- python38Packages.phik
- python38Packages.postorius
- python38Packages.python-daemon
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.readme
- python38Packages.readme_renderer
- python38Packages.restview
- python38Packages.rich
- python38Packages.runway-python
- python38Packages.salmon-mail
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.toggl-cli
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
