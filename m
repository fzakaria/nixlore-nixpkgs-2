From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.networkx: 2.5.1 -> 2.6.2
Date: Mon, 16 Aug 2021 03:57:31 +0000
Message-ID: <134186.c899194660@nixpkgs.nixlore.dev>
In-Reply-To: <134186@nixpkgs.nixlore.dev>
References: <134186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134186#issuecomment-899194660
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134186` at cd7360f1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.textacy
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.streamz
- python39Packages.textacy

  35 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/d21ca897cb04e0156975319902bf0cbb>
- python38Packages.asdf <https://gist.github.com/b17dc54cee32d7517d096977da8bdf46>
- python38Packages.cirq-core <https://gist.github.com/7c0ba3a33457575f6cfa388fec567a03>
- python38Packages.dask-image <https://gist.github.com/7599f3c5c68275415acb60c1b42be77b>
- python38Packages.gradient <https://gist.github.com/e7d4d4ad4c33a48ffbb1df7c93f77d2c>
- python38Packages.gradient-utils <https://gist.github.com/5d283a45010b1547abeae2aa1608c780>
- python38Packages.kmapper <https://gist.github.com/c8d5743786f9995130199d4d5c388002>
- python38Packages.picos <https://gist.github.com/6d2a8f2806ccc462ba858d76aaf5332d>
- python38Packages.pymatgen-lammps <https://gist.github.com/177d822515fbd8de5c271a33cf394f85>
- python38Packages.pyregion <https://gist.github.com/507d41f9b39cddd95a37c9232349357d>
- python38Packages.pytest-astropy <https://gist.github.com/841d48aebbb509ae7938841104b60397>
- python38Packages.qcelemental <https://gist.github.com/6f26f118c0d95d22d6583bd088f04601>
- python38Packages.reproject <https://gist.github.com/a815dced54d1e4c2506323bac47e0a99>
- python38Packages.rl-coach <https://gist.github.com/b8da77c868c8d2bdb0f7ba073dfe8c4e>
- python38Packages.scikit-fuzzy <https://gist.github.com/82f4e4152c87ce606cd930c902b136e7>
- python38Packages.scikit-tda <https://gist.github.com/9713149e1db97689104c8967ee8cc193>
- python38Packages.stytra <https://gist.github.com/76cd632e87607db134804d2658ddcdc2>
- python39Packages.aplpy <https://gist.github.com/206b49e4b5c17ab162fc06f348a1ff05>
- python39Packages.asdf <https://gist.github.com/a7982a96eda9556a2a597c2feedc068f>
- python39Packages.cirq-core <https://gist.github.com/3edc7f3273484fb99d2db331c24c7ed7>
- python39Packages.dask-image <https://gist.github.com/4e9d0ee1f1e28e78f14874468cec00d3>
- python39Packages.gradient <https://gist.github.com/a33194f12bbad16888cf949a1a1d7f47>
- python39Packages.gradient-utils <https://gist.github.com/f46ea941c121a5f3f6ffbc26635960b4>
- python39Packages.kmapper <https://gist.github.com/a8b605a7749a2f4ab3a0575e05b19837>
- python39Packages.picos <https://gist.github.com/d57614d36a1d338686bf03489c603fef>
- python39Packages.pymatgen-lammps <https://gist.github.com/17d448ceeff2f8a9ffad12226d0c0ee7>
- python39Packages.pyregion <https://gist.github.com/41e3879f28002ad1affd05e9cb84b6cc>
- python39Packages.pytest-astropy <https://gist.github.com/f768b6ea7a2c60d48ba543576056f72b>
- python39Packages.qcelemental <https://gist.github.com/7c918e8e45ef284d5df2113d16f24215>
- python39Packages.reproject <https://gist.github.com/aebc8c18ec63dd8ecb1c232bbbf57d79>
- python39Packages.rl-coach <https://gist.github.com/19d8abc03873dab0f26a91291002dfb1>
- python39Packages.scikit-fuzzy <https://gist.github.com/a3e3b2d6d23d6411f19a1bbeff0be7b8>
- python39Packages.scikit-tda <https://gist.github.com/caf040a36e7e86744c9908ddc0cf4cfa>
- python39Packages.stytra <https://gist.github.com/e6354941000cbe3318da372db532734f>
- tribler <https://gist.github.com/8980bdc509ccb34789ebcb54040f559c>

  53 packages skipped due to time constraints:

- mailman-web (python39Packages.mailman-web)
- python38Packages.angr
- python38Packages.angrop
- python38Packages.batchgenerators
- python38Packages.cirq
- python38Packages.cirq-google
- python38Packages.graph_nets
- python38Packages.graspologic
- python38Packages.imgaug
- python38Packages.mask-rcnn
- ...

  84 packages built successfully:

- cwltool
- dvc
- dvc-with-remotes
- knockpy
- lndmanage
- mathlibtools (python39Packages.mathlibtools)
- python38Packages.androguard
- python38Packages.castepxbin
- python38Packages.celery
- python38Packages.cfn-lint
- python38Packages.colormath
- python38Packages.django-raster
- python38Packages.django_silk
- python38Packages.djmail
- python38Packages.flower
- python38Packages.gensim
- python38Packages.glymur
- python38Packages.hyperkitty
- python38Packages.hyperopt
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.mailman-web
- python38Packages.mathlibtools
- python38Packages.mesa
- python38Packages.moto
- python38Packages.networkx
- python38Packages.nitime
- python38Packages.pims
- python38Packages.prov
- python38Packages.pycflow2dot
- python38Packages.pymatgen
- python38Packages.pytest-astropy-header
- python38Packages.python-louvain
- python38Packages.pythran
- python38Packages.pyvis
- python38Packages.retworkx
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.smart-open
- python39Packages.androguard
- python39Packages.castepxbin
- python39Packages.celery
- python39Packages.cfn-lint
- python39Packages.colormath
- python39Packages.django-raster
- python39Packages.django_silk
- python39Packages.djmail
- python39Packages.flower
- python39Packages.gensim
- python39Packages.glymur
- python39Packages.hyperopt
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.mesa
- python39Packages.moto
- python39Packages.networkx
- python39Packages.nitime
- python39Packages.pims
- python39Packages.prov
- python39Packages.pycflow2dot
- python39Packages.pymatgen
- python39Packages.pytest-astropy-header
- python39Packages.python-louvain
- python39Packages.pythran
- python39Packages.pyvis
- python39Packages.retworkx
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.smart-open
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

  2 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/networkx/default.nix:22:3:
```
   |
22 |   checkPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/networkx/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134186` at cd7360f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/f81c406b2ae527d3d1880f0175303d0b>
- python38Packages.asdf <https://gist.github.com/ee53fa66a38bb26988c031e6c8719eed>
- python38Packages.gradient <https://gist.github.com/05db8266ca7726098b183a88e83ee476>
- python38Packages.gradient-utils <https://gist.github.com/87912f309a8678d0dddab6427ff6d3f3>
- python38Packages.pathy <https://gist.github.com/ef2a111317926824ee74d1c013a21e1c>
- python38Packages.pymatgen-lammps <https://gist.github.com/662df4c76b3002c0668954b06b81ee87>
- python38Packages.pyregion <https://gist.github.com/ef6386345d87d947a24145b898171586>
- python38Packages.pytest-astropy <https://gist.github.com/acfcf64744c0ef59c6aa0b1a0ac9cce6>
- python38Packages.reproject <https://gist.github.com/a30f8052a68705caddef73f385a68820>
- python38Packages.rl-coach <https://gist.github.com/52da544446e2b2299e1b775760465bc2>
- python38Packages.scikit-fuzzy <https://gist.github.com/8ab5f206b1eea0c8cbc97b2d91945c8d>
- python39Packages.aplpy <https://gist.github.com/7a4a9a6f87b220b148bd55a4441b84c5>
- python39Packages.asdf <https://gist.github.com/cc60e31eec81b37e147c129f519967d4>
- python39Packages.gradient <https://gist.github.com/0100339b8d653db22523b1a2183bae35>
- python39Packages.gradient-utils <https://gist.github.com/848cae5f4ce9a8d6740170322ea0bfd2>
- python39Packages.pathy <https://gist.github.com/b2336c22d671afd9c9bc0ac71a1210f8>
- python39Packages.pymatgen-lammps <https://gist.github.com/185920d2c443da54b36279ff54517435>
- python39Packages.pyregion <https://gist.github.com/1c8a3aed631c23bc35966e3c28395848>
- python39Packages.pytest-astropy <https://gist.github.com/cd6cd609653975592148d25927dcf01e>
- python39Packages.reproject <https://gist.github.com/748313bfb0d669c108da9ff682ac3ab9>
- python39Packages.rl-coach <https://gist.github.com/5f1a3654614503a3eb4f9a5c4685564c>
- python39Packages.scikit-fuzzy <https://gist.github.com/e7819fa137e6dbb749ad55f2447a4fce>
- python39Packages.sunpy <https://gist.github.com/4e93be3b3ebe0367dbb1b18aadaff949>

  60 packages skipped due to time constraints:

- mailman-web (python39Packages.mailman-web)
- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.cirq
- python38Packages.cirq-core
- python38Packages.cirq-google
- python38Packages.cnvkit
- python38Packages.graph_nets
- python38Packages.graspologic
- python38Packages.hyperkitty
- ...

  112 packages built successfully:

- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- cwltool
- dvc
- dvc-with-remotes
- fdroidserver
- knockpy
- lndmanage
- mathlibtools (python39Packages.mathlibtools)
- python38Packages.androguard
- python38Packages.angr
- python38Packages.angrop
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.castepxbin
- python38Packages.celery
- python38Packages.cfn-lint
- python38Packages.colormath
- python38Packages.dask-image
- python38Packages.django-raster
- python38Packages.django_silk
- python38Packages.djmail
- python38Packages.flower
- python38Packages.gensim
- python38Packages.glymur
- python38Packages.hyperopt
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.kmapper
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
- python38Packages.pytest-astropy-header
- python38Packages.python-louvain
- python38Packages.pythran
- python38Packages.pyvis
- python38Packages.qcelemental
- python38Packages.qcengine
- python38Packages.retworkx
- python38Packages.scikit-tda
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.smart-open
- python38Packages.stytra
- python38Packages.tensorboardx
- python39Packages.androguard
- python39Packages.angr
- python39Packages.angrop
- python39Packages.batchgenerators
- python39Packages.castepxbin
- python39Packages.celery
- python39Packages.cfn-lint
- python39Packages.colormath
- python39Packages.dask-image
- python39Packages.django-raster
- python39Packages.django_silk
- python39Packages.djmail
- python39Packages.flower
- python39Packages.gensim
- python39Packages.glymur
- python39Packages.hyperopt
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.kmapper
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
- python39Packages.pytest-astropy-header
- python39Packages.python-louvain
- python39Packages.pythran
- python39Packages.pyvis
- python39Packages.qcelemental
- python39Packages.qcengine
- python39Packages.retworkx
- python39Packages.scikit-tda
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.smart-open
- python39Packages.stytra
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
- tribler

  2 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/networkx/default.nix:22:3:
```
   |
22 |   checkPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/networkx/default.nix:26:3:
```
   |
26 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
