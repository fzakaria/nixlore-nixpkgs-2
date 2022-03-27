From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipykernel: drop unneeded debugpy dependency to reduce closure size
Date: Sun, 27 Mar 2022 17:50:05 +0000
Message-ID: <154290.c1079983298@nixpkgs.nixlore.dev>
In-Reply-To: <154290@nixpkgs.nixlore.dev>
References: <154290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154290#issuecomment-1079983298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 154290` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python310Packages.skein
- python39Packages.skein

  10 packages failed to build and already failed to build on hydra master:

- python310Packages.ipympl: plain log <https://termbin.com/lwbe>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/84379e71d9f1e411bdc068a40cab1db4/raw/index.html>
- python310Packages.napari: log was empty
- python310Packages.onnx: log was empty
- python310Packages.spyder-kernels: plain log <https://termbin.com/7n1t>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/79e970304ead69c3b16376b60f22f46a/raw/index.html>
- python39Packages.elegy: log was empty
- python39Packages.ipympl: plain log <https://termbin.com/oksv>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d4fa85961411598553537b2170618912/raw/index.html>
- python39Packages.robotframework-tools: plain log <https://termbin.com/ljza>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d1fbca86405f5e2a2de65acf740b0a89/raw/index.html>
- python39Packages.spyder-kernels: plain log <https://termbin.com/dyun>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/bc4d1d69ea713d258410138369b7f69f/raw/index.html>
- python39Packages.treex: log was empty
- streamlit: plain log <https://termbin.com/9lec>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/a2d366db1f1ff22fc935c8ab7ec1b825/raw/index.html>

149 packages built:

- coconut (python39Packages.coconut)
- ihaskell
- inkcut
- inkscape-extensions.inkcut
- jupyter
- napari (python39Packages.napari)
- opsdroid
- python310Packages.Nikola
- python310Packages.Pweave
- python310Packages.ansible-kernel
- python310Packages.atomman
- python310Packages.bash_kernel
- python310Packages.batchspawner
- python310Packages.coconut
- python310Packages.cufflinks
- python310Packages.dockerspawner
- python310Packages.folium
- python310Packages.ilua
- python310Packages.ipydatawidgets
- python310Packages.ipykernel
- python310Packages.ipyparallel
- python310Packages.ipyvue
- python310Packages.ipyvuetify
- python310Packages.ipywidgets
- python310Packages.jupyter
- python310Packages.jupyter-c-kernel
- python310Packages.jupyter-lsp
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyter-sphinx
- python310Packages.jupyter_console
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
- python310Packages.kmapper
- python310Packages.lightparam
- python310Packages.livelossplot
- python310Packages.metakernel
- python310Packages.napari-console
- python310Packages.nbclassic
- python310Packages.nbclient
- python310Packages.nbconflux
- python310Packages.nbconvert
- python310Packages.nbdime
- python310Packages.nbsmoke
- python310Packages.nbsphinx
- python310Packages.nbval
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notedown
- python310Packages.oauthenticator
- python310Packages.osmnx
- python310Packages.papermill
- python310Packages.potentials
- python310Packages.pydeck
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.qiskit-terra
- python310Packages.qtconsole
- python310Packages.vega
- python310Packages.widgetsnbextension
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.ansible-kernel
- python39Packages.atomman
- python39Packages.augmax
- python39Packages.bash_kernel
- python39Packages.batchspawner
- python39Packages.cufflinks
- python39Packages.datashader
- python39Packages.dockerspawner
- python39Packages.einops
- python39Packages.ffcv
- python39Packages.folium
- python39Packages.ilua
- python39Packages.ipydatawidgets
- python39Packages.ipykernel
- python39Packages.ipyparallel
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-c-kernel
- python39Packages.jupyter-lsp
- python39Packages.jupyter-server-mathjax
- python39Packages.jupyter-sphinx
- python39Packages.jupyter_console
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
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.metakernel
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.napari-console
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbdime
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.nbval
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.onnx
- python39Packages.osmnx
- python39Packages.papermill
- python39Packages.phik
- python39Packages.potentials
- python39Packages.pydeck
- python39Packages.pygmo
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.qiskit-terra
- python39Packages.qtconsole
- python39Packages.stytra
- python39Packages.vega
- python39Packages.widgetsnbextension
- python39Packages.zetup
