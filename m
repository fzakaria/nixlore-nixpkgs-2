From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: switch to pytestCheckHook
Date: Wed, 26 May 2021 19:51:20 +0000
Message-ID: <124528.c849072895@nixpkgs.nixlore.dev>
In-Reply-To: <124528@nixpkgs.nixlore.dev>
References: <124528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124528#issuecomment-849072895
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124528` at 6874b700 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- mlflow-server
- python38Packages.flower
- python38Packages.mlflow
- python39Packages.flower
- python39Packages.mlflow

  1 package failed to build:

- ib-controller <https://gist.github.com/9ba49cfe04e62d0e6d9d6ae3db3d6bd6>

  4 packages skipped due to time constraints:

- crowbar
- grab-site
- home-assistant
- tts

  142 packages built successfully:

- Fabric (python38Packages.Fabric)
- afew
- ansible (ansible_2_10 ,python38Packages.ansible-base)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_9 (python38Packages.ansible)
- arion
- aws-sam-cli
- azure-cli
- b4
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- cinnamon.warpinator
- cligh
- deja-dup
- dkimpy (python38Packages.dkimpy)
- docker-compose
- duplicity
- duply
- dvc-with-remotes
- etebase-server (python38Packages.etebase-server ,python39Packages.etebase-server)
- fdroidserver
- gnome-keysign
- kargo
- magic-wormhole (python38Packages.magic-wormhole)
- mailman
- mathlibtools (python38Packages.mathlibtools)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- mycli
- onlykey-cli
- pwntools (python38Packages.pwntools)
- python38Packages.PyGithub
- python38Packages.ansible-collections
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.authheaders
- python38Packages.autobahn
- python38Packages.celery
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.criticality-score
- python38Packages.daphne
- python38Packages.discordpy
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.docker
- python38Packages.dockerspawner
- python38Packages.entrance-with-router-features
- python38Packages.fortiosapi
- python38Packages.howdoi
- python38Packages.junos-eznc
- python38Packages.jupyter-repo2docker
- python38Packages.keep
- python38Packages.labgrid
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python38Packages.moto
- python38Packages.ncclient
- python38Packages.paramiko
- python38Packages.patator
- python38Packages.proxmoxer
- python38Packages.pymacaroons
- python38Packages.pynacl
- python38Packages.pysftp
- python38Packages.pytest-ansible
- python38Packages.robotframework-sshlibrary
- python38Packages.scp
- python38Packages.signedjson
- python38Packages.sshtunnel
- python38Packages.tensorboardx
- python38Packages.tern
- webssh (python38Packages.webssh)
- python39Packages.Fabric
- python39Packages.PyGithub
- python39Packages.ansible
- python39Packages.ansible-base
- python39Packages.ansible-collections
- python39Packages.ansible-kernel
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.authheaders
- python39Packages.autobahn
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.celery
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.criticality-score
- python39Packages.daphne
- python39Packages.discordpy
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.dkimpy
- python39Packages.docker
- python39Packages.dockerspawner
- python39Packages.entrance-with-router-features
- python39Packages.fortiosapi
- python39Packages.howdoi
- python39Packages.junos-eznc
- python39Packages.jupyter-repo2docker
- python39Packages.keep
- python39Packages.labgrid
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- python39Packages.mathlibtools
- python39Packages.moto
- python39Packages.ncclient
- python39Packages.paramiko
- python39Packages.proxmoxer
- python39Packages.pwntools
- python39Packages.pymacaroons
- python39Packages.pynacl
- python39Packages.pysftp
- python39Packages.pytest-ansible
- python39Packages.robotframework-sshlibrary
- python39Packages.scp
- python39Packages.signedjson
- python39Packages.sshtunnel
- python39Packages.tensorboardx
- python39Packages.tern
- python39Packages.webssh
- qutebrowser
- remarkable-mouse
- rmview
- run-scaled
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- vorta
- xpra

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
