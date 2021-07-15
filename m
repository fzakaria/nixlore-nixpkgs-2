From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.docker: 4.4.4 -> 5.0.0, docker-compose: 1.28.6 -> 1.29.2
Date: Thu, 15 Jul 2021 23:42:20 +0000
Message-ID: <130322.c881077072@nixpkgs.nixlore.dev>
In-Reply-To: <130322@nixpkgs.nixlore.dev>
References: <130322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130322#issuecomment-881077072
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130322` at 8fd04c72 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- mlflow-server <https://gist.github.com/bae0db774e82f29326325132d85cb698>
- python38Packages.flower <https://gist.github.com/df4b7e81b2d9ad6b5e2f342fca55e4b0>
- python38Packages.mlflow <https://gist.github.com/94f1a008fe4ffb6fa99f1404d474c287>
- python39Packages.flower <https://gist.github.com/0e840c01972e68827a1a43c0c015473b>
- python39Packages.mlflow <https://gist.github.com/42058307e228bb62ba34e7d88d078e20>

  3 packages skipped due to time constraints:

- python38Packages.tensorboardx
- python39Packages.tensorboardx
- tts

  31 packages built successfully:

- arion
- aws-sam-cli
- docker-compose
- fdroidserver
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.docker
- python38Packages.dockerspawner
- python38Packages.jupyter-repo2docker
- python38Packages.moto
- python38Packages.tern
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.docker
- python39Packages.dockerspawner
- python39Packages.jupyter-repo2docker
- python39Packages.moto
- python39Packages.tern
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130322` at 8fd04c72 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- buildbot <https://gist.github.com/53a885dfb3c7b9b2d7ac2564e929c7f0> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/fc6c1221032f1acdfb6eb621d5ceda4a> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/5ef15043cd891b3c9241c3a185376442> (python38Packages.buildbot-ui)
- mlflow-server <https://gist.github.com/188afef43ccf86846110ae916a770d08>
- python38Packages.flower <https://gist.github.com/2cb4296fb359bafadae484ba1b891882>
- python38Packages.mlflow <https://gist.github.com/6d16839d4c27017abfee568cd31940f1>
- python39Packages.buildbot <https://gist.github.com/f57776d4808c6b7b8e25306d8a5cf375>
- python39Packages.buildbot-full <https://gist.github.com/d0101abe9ffc6e440eaa1a2428828f51>
- python39Packages.buildbot-ui <https://gist.github.com/26c36fce811dec87450237f5e9a7d368>
- python39Packages.flower <https://gist.github.com/70ba934f9a7af88baa550059e12d0612>
- python39Packages.mlflow <https://gist.github.com/707d5daa43161cd712d0a3104d29a665>

  1 package skipped due to time constraints:

- tts

  33 packages built successfully:

- arion
- aws-sam-cli
- docker-compose
- fdroidserver
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.docker
- python38Packages.dockerspawner
- python38Packages.jupyter-repo2docker
- python38Packages.moto
- python38Packages.tensorboardx
- python38Packages.tern
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.docker
- python39Packages.dockerspawner
- python39Packages.jupyter-repo2docker
- python39Packages.moto
- python39Packages.tensorboardx
- python39Packages.tern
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
