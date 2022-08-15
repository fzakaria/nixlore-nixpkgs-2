From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nbconvert: use mistune 2.x
Date: Mon, 15 Aug 2022 20:22:19 +0000
Message-ID: <186804.c1215750385@nixpkgs.nixlore.dev>
In-Reply-To: <186804@nixpkgs.nixlore.dev>
References: <186804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186804#issuecomment-1215750385
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186804` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  51 packages failed to build and already failed to build on hydra master:

- manim: log was empty
- python310Packages.arviz: log was empty
- python310Packages.batchspawner: log was empty
- python310Packages.dalle-mini: log was empty
- python310Packages.dockerspawner: log was empty
- python310Packages.elegy: log was empty
- python310Packages.folium: log was empty
- python310Packages.jupyterhub: log was empty
- python310Packages.jupyterhub-ldapauthenticator: log was empty
- python310Packages.jupyterhub-systemdspawner: log was empty
- python310Packages.jupyterhub-tmpauthenticator: log was empty
- python310Packages.jupyterlab: log was empty
- python310Packages.jupyterlab-git: log was empty
- python310Packages.jupyterlab-lsp: log was empty
- python310Packages.jupytext: log was empty
- python310Packages.nbclassic: log was empty
- python310Packages.oauthenticator: log was empty
- python310Packages.osmnx: log was empty
- python310Packages.pymc: log was empty
- python310Packages.qiskit: log was empty
- python310Packages.qiskit-aer: log was empty
- python310Packages.qiskit-finance: log was empty
- python310Packages.qiskit-ibmq-provider: log was empty
- python310Packages.qiskit-ignis: log was empty
- python310Packages.qiskit-nature: log was empty
- python310Packages.qiskit-optimization: log was empty
- spyder: log was empty
- python310Packages.treex: log was empty
- python39Packages.arviz: log was empty
- python39Packages.dalle-mini: log was empty
- python39Packages.elegy: log was empty
- python39Packages.folium: log was empty
- python39Packages.jupyterlab: log was empty
- python39Packages.jupyterlab-git: log was empty
- python39Packages.jupyterlab-lsp: log was empty
- python39Packages.jupyterlab_server: log was empty
- python39Packages.jupytext: log was empty
- python39Packages.modeled: log was empty
- python39Packages.nbclassic: log was empty
- python39Packages.osmnx: log was empty
- python39Packages.pymc: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-aer: log was empty
- python39Packages.qiskit-finance: log was empty
- python39Packages.qiskit-ibmq-provider: log was empty
- python39Packages.qiskit-ignis: log was empty
- python39Packages.qiskit-nature: log was empty
- python39Packages.qiskit-optimization: log was empty
- python39Packages.robotframework-tools: log was empty
- python39Packages.spyder: log was empty
- python39Packages.treex: log was empty

  2 packages failed to build and are new build failures:

- (python310Packages.spyder): log was empty
- wolfram-notebook: log was empty

67 packages built:

- ihaskell
- jupyter
- opsdroid
- python310Packages.Nikola
- python310Packages.Pweave
- python310Packages.ansible-kernel
- python310Packages.augmax
- python310Packages.datashader
- python310Packages.einops
- python310Packages.jupyter
- python310Packages.jupyter-lsp
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyter-sphinx
- python310Packages.jupyter_server
- python310Packages.jupyterlab_launcher
- python310Packages.jupyterlab_server
- python310Packages.livelossplot
- python310Packages.nbconflux
- python310Packages.nbconvert
- python310Packages.nbdime
- python310Packages.nbsmoke
- python310Packages.nbsphinx
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notedown
- python310Packages.papermill
- python310Packages.phik
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-terra
- python310Packages.vega
- python310Packages.xarray-einstats
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.augmax
- python39Packages.batchspawner
- python39Packages.datashader
- python39Packages.dockerspawner
- python39Packages.einops
- python39Packages.jupyter
- python39Packages.jupyter-lsp
- python39Packages.jupyter-server-mathjax
- python39Packages.jupyter-sphinx
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab_launcher
- python39Packages.livelossplot
- python39Packages.moretools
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
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-terra
- python39Packages.vega
- python39Packages.xarray-einstats
- python39Packages.zetup

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ihaskell:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/4ss4y20jchfj2v2808m19kgryawn6v49-ihaskell-with-packages' from 'daemon'
When evaluating attribute ‘ihaskell’:
warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:433:12:
```
    |
433 |          , paths
    |            ^
```
