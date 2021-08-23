From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notebook: 6.4.0 -> 6.4.3
Date: Mon, 23 Aug 2021 11:41:04 +0000
Message-ID: <135099.c903688664@nixpkgs.nixlore.dev>
In-Reply-To: <135099@nixpkgs.nixlore.dev>
References: <135099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135099#issuecomment-903688664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135099` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.skein
- python39Packages.skein

1 package blacklisted:

- tests.nixos-functions.nixos-test

  6 packages failed to build and already failed to build on hydra master:

- python38Packages.ipydatawidgets: log was empty
- python38Packages.jupyterlab-git: log was empty
- python38Packages.nbdime: log was empty
- python39Packages.ipydatawidgets: log was empty
- python39Packages.jupyterlab-git: log was empty
- python39Packages.nbdime: log was empty

  1 package failed to build and are new build failure:

- nixos-install-tools: log was empty

86 packages built:

- ihaskell
- jupyter
- python38Packages.Nikola
- python38Packages.ansible-kernel
- python38Packages.batchspawner
- python38Packages.cufflinks
- python38Packages.datashader
- python38Packages.dockerspawner
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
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
- python38Packages.jupyterlab_launcher
- python38Packages.jupytext
- python38Packages.kmapper
- python38Packages.lightparam
- python38Packages.nbclassic
- python38Packages.nbclient
- python38Packages.nbsmoke
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.papermill
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.scikit-tda
- python38Packages.stytra
- python38Packages.vega
- python38Packages.widgetsnbextension
- python39Packages.Nikola
- python39Packages.ansible-kernel
- python39Packages.batchspawner
- python39Packages.cufflinks
- python39Packages.datashader
- python39Packages.dockerspawner
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab_launcher
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbsmoke
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.papermill
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.scikit-tda
- python39Packages.stytra
- python39Packages.vega
- python39Packages.widgetsnbextension

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ihaskell:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;
