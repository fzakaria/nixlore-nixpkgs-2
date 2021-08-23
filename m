From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: fix cross compilation
Date: Mon, 23 Aug 2021 20:09:49 +0000
Message-ID: <135447.c904085472@nixpkgs.nixlore.dev>
In-Reply-To: <135447@nixpkgs.nixlore.dev>
References: <135447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135447#issuecomment-904085472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135447` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

19 packages marked as broken and skipped:

- mlflow-server
- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.mlflow
- python38Packages.pathy
- python38Packages.rl-coach
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.clifford
- python39Packages.dask-jobqueue
- python39Packages.dask-xgboost
- python39Packages.mlflow
- python39Packages.pathy
- python39Packages.rl-coach
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  11 packages failed to build and already failed to build on hydra master:

- home-assistant: log was empty
- mailman: log was empty
- paperless-ng: log was empty
- python38Packages.mailman: log was empty
- python38Packages.mailman-hyperkitty: log was empty
- python38Packages.tokenizers: log was empty
- python38Packages.transformers: log was empty
- python39Packages.mailman: log was empty
- python39Packages.mailman-hyperkitty: log was empty
- python39Packages.tokenizers: log was empty
- python39Packages.transformers: log was empty

  1 package failed to build and are new build failure:

- ib-controller: log was empty

229 packages built:

- Fabric (python39Packages.Fabric)
- afew
- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- ansible_2_9 (python39Packages.ansible)
- arion
- aws-sam-cli
- azure-cli
- b4
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- cinnamon.warpinator
- cligh
- crowbar
- deja-dup
- dkimpy (python39Packages.dkimpy)
- docker-compose
- duplicity
- duply
- dvc-with-remotes
- etebase-server (python38Packages.etebase-server ,python39Packages.etebase-server)
- fdroidserver
- gnome-keysign
- grab-site
- magic-wormhole (python39Packages.magic-wormhole)
- mathlibtools (python39Packages.mathlibtools)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- mycli
- onlykey-agent
- onlykey-cli
- pwntools (python39Packages.pwntools)
- python38Packages.Fabric
- python38Packages.PyGithub
- python38Packages.ansible
- python38Packages.ansible-base
- python38Packages.ansible-core
- python38Packages.ansible-kernel
- python38Packages.ansible-lint
- python38Packages.ansible-runner
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.authheaders
- python38Packages.autobahn
- python38Packages.batchgenerators
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.caffe
- python38Packages.celery
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.criticality-score
- python38Packages.daphne
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-glm
- python38Packages.dask-image
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.discordpy
- python38Packages.distributed
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.dkimpy
- python38Packages.docker
- python38Packages.dockerspawner
- python38Packages.entrance-with-router-features
- python38Packages.fastparquet
- python38Packages.flower
- python38Packages.fortiosapi
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.gensim
- python38Packages.glymur
- python38Packages.howdoi
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.junos-eznc
- python38Packages.jupyter-repo2docker
- python38Packages.keep
- python38Packages.labgrid
- python38Packages.magic-wormhole
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.mask-rcnn
- python38Packages.mathlibtools
- python38Packages.moto
- python38Packages.ncclient
- python38Packages.paramiko
- python38Packages.patator
- python38Packages.pims
- python38Packages.proxmoxer
- python38Packages.pwntools
- python38Packages.pyfftw
- python38Packages.pymacaroons
- python38Packages.pynacl
- python38Packages.pyregion
- python38Packages.pysftp
- python38Packages.pytest-ansible
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.reproject
- python38Packages.robotframework-sshlibrary
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.scp
- python38Packages.signedjson
- python38Packages.slack-sdk
- python38Packages.slicedimage
- python38Packages.smart-open
- python38Packages.sparse
- python38Packages.spectral-cube
- python38Packages.sshtunnel
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.stytra
- python38Packages.sunpy
- python38Packages.tensorboardx
- python38Packages.tensorly
- python38Packages.tern
- python38Packages.webssh
- python39Packages.PyGithub
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.authheaders
- python39Packages.autobahn
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.celery
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.criticality-score
- python39Packages.daphne
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-glm
- python39Packages.dask-image
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.datasets
- python39Packages.datashader
- python39Packages.discordpy
- python39Packages.distributed
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.docker
- python39Packages.dockerspawner
- python39Packages.entrance-with-router-features
- python39Packages.fastparquet
- python39Packages.flower
- python39Packages.fortiosapi
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.glymur
- python39Packages.howdoi
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.intake
- python39Packages.junos-eznc
- python39Packages.jupyter-repo2docker
- python39Packages.keep
- python39Packages.labgrid
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.mask-rcnn
- python39Packages.moto
- python39Packages.ncclient
- python39Packages.paramiko
- python39Packages.pims
- python39Packages.proxmoxer
- python39Packages.pyfftw
- python39Packages.pymacaroons
- python39Packages.pynacl
- python39Packages.pyregion
- python39Packages.pysftp
- python39Packages.pytest-ansible
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.reproject
- python39Packages.robotframework-sshlibrary
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.scp
- python39Packages.signedjson
- python39Packages.slack-sdk
- python39Packages.slicedimage
- python39Packages.smart-open
- python39Packages.sparse
- python39Packages.spectral-cube
- python39Packages.sshtunnel
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.stytra
- python39Packages.sunpy
- python39Packages.tensorboardx
- python39Packages.tensorly
- python39Packages.tern
- webssh (python39Packages.webssh)
- qutebrowser
- remarkable-mouse
- rmview
- run-scaled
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
- tahoe-lafs
- toil
- tts
- vorta
- xpra
- xpraWithNvenc
