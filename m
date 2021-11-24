From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbclient: 0.5.8 -> 0.5.9, fix build
Date: Wed, 24 Nov 2021 23:24:15 +0000
Message-ID: <146813.c978445561@nixpkgs.nixlore.dev>
In-Reply-To: <146813@nixpkgs.nixlore.dev>
References: <146813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146813#issuecomment-978445561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 146813` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- cq-editor
- python38Packages.skein
- python38Packages.spyder
- python39Packages.skein

  30 packages failed to build and already failed to build on hydra master:

- python38Packages.atomman: log was empty
- python38Packages.ipydatawidgets: log was empty
- python38Packages.ipympl: log was empty
- python38Packages.potentials: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aer: log was empty
- python38Packages.qiskit-aqua: log was empty
- python38Packages.qiskit-finance: log was empty
- python38Packages.qiskit-ibmq-provider: log was empty
- python38Packages.qiskit-ignis: log was empty
- python38Packages.qiskit-machine-learning: log was empty
- python38Packages.qiskit-nature: log was empty
- python38Packages.qiskit-optimization: log was empty
- python38Packages.qiskit-terra: log was empty
- python38Packages.robotframework-tools: log was empty
- python39Packages.atomman: log was empty
- python39Packages.ipydatawidgets: log was empty
- python39Packages.ipympl: log was empty
- python39Packages.potentials: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-aer: log was empty
- python39Packages.qiskit-aqua: log was empty
- python39Packages.qiskit-finance: log was empty
- python39Packages.qiskit-ibmq-provider: log was empty
- python39Packages.qiskit-ignis: log was empty
- python39Packages.qiskit-machine-learning: log was empty
- python39Packages.qiskit-nature: log was empty
- python39Packages.qiskit-optimization: log was empty
- python39Packages.qiskit-terra: log was empty
- python39Packages.robotframework-tools: log was empty

  1 package failed to build and are new build failure:

- python38Packages.datashader: log was empty

102 packages built:

- ihaskell
- jupyter
- opsdroid
- python38Packages.Nikola
- python38Packages.Pweave
- python38Packages.ansible-kernel
- python38Packages.batchspawner
- python38Packages.cufflinks
- python38Packages.dockerspawner
- python38Packages.einops
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-server-mathjax
- python38Packages.jupyter-sphinx
- python38Packages.jupyter_server
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab-git
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.kmapper
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.nbclassic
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
- python38Packages.phik
- python38Packages.pydeck
- python38Packages.stytra
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.batchspawner
- python39Packages.cufflinks
- python39Packages.datashader
- python39Packages.dockerspawner
- python39Packages.einops
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-server-mathjax
- python39Packages.jupyter-sphinx
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbdime
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.papermill
- python39Packages.phik
- python39Packages.pydeck
- python39Packages.stytra
- python39Packages.vega
- python39Packages.widgetsnbextension
- python39Packages.zetup

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ihaskell:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:372:12:
```
    |
372 |          , paths
    |            ^
```
