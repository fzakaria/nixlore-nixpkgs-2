From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-jupyter: init at 0.22.0
Date: Fri, 30 Sep 2022 21:27:05 +0000
Message-ID: <193735.c1264039018@nixpkgs.nixlore.dev>
In-Reply-To: <193735@nixpkgs.nixlore.dev>
References: <193735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193735#issuecomment-1264039018
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- ihaskell
- python310Packages.pymc3
- python39Packages.pymc3

  56 packages failed to build:

- manim
- python310Packages.dalle-mini
- python310Packages.elegy
- python310Packages.jupyter-lsp
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyter_server
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.mkdocs-jupyter
- python310Packages.nbclassic
- python310Packages.nbdime
- python310Packages.notebook-shim
- python310Packages.pymc
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- spyder (python310Packages.spyder)
- python39Packages.dalle-mini
- python39Packages.elegy
- python39Packages.jupyter-lsp
- python39Packages.jupyter-server-mathjax
- python39Packages.jupyter_server
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab-lsp
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mkdocs-jupyter
- python39Packages.modeled
- python39Packages.nbclassic
- python39Packages.nbdime
- python39Packages.notebook-shim
- python39Packages.pymc
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.qiskit-terra
- python39Packages.robotframework-tools
- python39Packages.spyder
- sage
- sageWithDoc
- wolfram-notebook

  69 packages built:

- jupyter
- opsdroid
- python310Packages.Nikola
- python310Packages.Pweave
- python310Packages.ansible-kernel
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.batchspawner
- python310Packages.datashader
- python310Packages.dockerspawner
- python310Packages.einops
- python310Packages.folium
- python310Packages.jupyter
- python310Packages.jupyter-sphinx
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterlab_launcher
- python310Packages.livelossplot
- python310Packages.nbconflux
- python310Packages.nbconvert
- python310Packages.nbsmoke
- python310Packages.nbsphinx
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notedown
- python310Packages.oauthenticator
- python310Packages.osmnx
- python310Packages.phik
- python310Packages.pymoo
- python310Packages.treex
- python310Packages.vega
- python310Packages.xarray-einstats
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.arviz
- python39Packages.augmax
- python39Packages.batchspawner
- python39Packages.datashader
- python39Packages.dockerspawner
- python39Packages.einops
- python39Packages.folium
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab_launcher
- python39Packages.livelossplot
- python39Packages.moretools
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.osmnx
- python39Packages.phik
- python39Packages.pymoo
- python39Packages.treex
- python39Packages.vega
- python39Packages.xarray-einstats
- python39Packages.zetup
- quarto

jupyter-server seems to be broken on master :
```sh
$ hydra-check python310Packages.jupyter_server
Build Status for nixpkgs.python310Packages.jupyter_server.x86_64-linux on unstable
✖ (Failed) python3.10-jupyter_server-1.19.1 from 2022-09-30 - https://hydra.nixos.org/build/192918384
```
