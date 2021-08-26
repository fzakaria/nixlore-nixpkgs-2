From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.networkx: 2.5.1 -> 2.6.2
Date: Thu, 26 Aug 2021 21:24:20 +0000
Message-ID: <134186.c906753419@nixpkgs.nixlore.dev>
In-Reply-To: <134186@nixpkgs.nixlore.dev>
References: <134186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134186#issuecomment-906753419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 134186` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

17 packages marked as broken and skipped:

- python38Packages.graph_nets
- python38Packages.nipype
- python38Packages.pathy
- python38Packages.pymatgen-lammps
- python38Packages.rl-coach
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.graph_nets
- python39Packages.nipype
- python39Packages.pathy
- python39Packages.pymatgen-lammps
- python39Packages.rl-coach
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- tribler

  11 packages failed to build and already failed to build on hydra master:

- buildbot-full: log was empty
- buildbot-ui: log was empty
- python38Packages.buildbot-full: log was empty
- python38Packages.buildbot-ui: log was empty
- python38Packages.gradient: log was empty
- python38Packages.graspologic: log was empty
- python38Packages.scikit-fuzzy: log was empty
- python39Packages.gradient: log was empty
- python39Packages.graspologic: log was empty
- python39Packages.scikit-fuzzy: log was empty
- tts: log was empty

  7 packages failed to build and are new build failures:

- (python39Packages.buildbot-full): log was empty
- (python39Packages.buildbot-ui): log was empty
- python38Packages.cnvkit: log was empty
- python38Packages.djmail: log was empty
- python38Packages.pomegranate: log was empty
- python39Packages.cnvkit: log was empty
- python39Packages.pomegranate: log was empty

160 packages built:

- buildbot (python39Packages.buildbot)
- cwltool
- dvc
- dvc-with-remotes
- fdroidserver
- knockpy
- lndmanage
- mailman-web (python39Packages.mailman-web)
- mathlibtools (python39Packages.mathlibtools)
- python38Packages.androguard
- python38Packages.angr
- python38Packages.angrop
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.buildbot
- python38Packages.caffe
- python38Packages.castepxbin
- python38Packages.celery
- python38Packages.cfn-lint
- python38Packages.cirq
- python38Packages.cirq-core
- python38Packages.cirq-google
- python38Packages.colormath
- python38Packages.dask-image
- python38Packages.django-raster
- python38Packages.django_silk
- python38Packages.flower
- python38Packages.gensim
- python38Packages.glymur
- python38Packages.gradient-utils
- python38Packages.hyperkitty
- python38Packages.hyperopt
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.kmapper
- python38Packages.mailman-web
- python38Packages.mask-rcnn
- python38Packages.mathlibtools
- python38Packages.mesa
- python38Packages.moto
- python38Packages.networkx
- python38Packages.nitime
- python38Packages.osmnx
- python38Packages.picos
- python38Packages.pims
- python38Packages.prov
- python38Packages.pycflow2dot
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyro-ppl
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.python-louvain
- python38Packages.pythran
- python38Packages.pyvis
- python38Packages.qcelemental
- python38Packages.qcengine
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.reproject
- python38Packages.retworkx
- python38Packages.scikit-tda
- python38Packages.scikitimage
- python38Packages.slack-sdk
- python38Packages.slicedimage
- python38Packages.smart-open
- python38Packages.spectral-cube
- python38Packages.streamz
- python38Packages.stytra
- python38Packages.sumo
- python38Packages.sunpy
- python38Packages.tensorboardx
- python39Packages.androguard
- python39Packages.angr
- python39Packages.angrop
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.castepxbin
- python39Packages.celery
- python39Packages.cfn-lint
- python39Packages.cirq
- python39Packages.cirq-core
- python39Packages.cirq-google
- python39Packages.colormath
- python39Packages.dask-image
- python39Packages.django-raster
- python39Packages.django_silk
- python39Packages.djmail
- python39Packages.flower
- python39Packages.gensim
- python39Packages.glymur
- python39Packages.gradient-utils
- python39Packages.hyperkitty
- python39Packages.hyperopt
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.kmapper
- python39Packages.mask-rcnn
- python39Packages.mesa
- python39Packages.moto
- python39Packages.networkx
- python39Packages.nitime
- python39Packages.osmnx
- python39Packages.picos
- python39Packages.pims
- python39Packages.prov
- python39Packages.pycflow2dot
- python39Packages.pymatgen
- python39Packages.pyregion
- python39Packages.pyro-ppl
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.python-louvain
- python39Packages.pythran
- python39Packages.pyvis
- python39Packages.qcelemental
- python39Packages.qcengine
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.reproject
- python39Packages.retworkx
- python39Packages.scikit-tda
- python39Packages.scikitimage
- python39Packages.slack-sdk
- python39Packages.slicedimage
- python39Packages.smart-open
- python39Packages.spectral-cube
- python39Packages.streamz
- python39Packages.stytra
- python39Packages.sumo
- python39Packages.sunpy
- python39Packages.tensorboardx
- selinux-python
- selinux-sandbox
- setools
- snakemake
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
