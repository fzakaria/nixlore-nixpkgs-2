From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docker: 4.4.3 -> 4.4.4
Date: Tue, 09 Mar 2021 08:31:11 +0000
Message-ID: <115454.c793544359@nixpkgs.nixlore.dev>
In-Reply-To: <115454@nixpkgs.nixlore.dev>
References: <115454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115454#issuecomment-793544359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115454` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- mlflow-server
- python38Packages.dockerspawner
- python38Packages.flower
- python38Packages.mlflow
- python39Packages.dockerspawner
- python39Packages.flower
- python39Packages.mlflow

  3 packages failed to build and already failed to build on hydra master:

- aws-sam-cli: log was empty
- python38Packages.tensorboardx: log was empty
- python39Packages.tensorboardx: log was empty

28 packages built:

- arion
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- docker-compose
- fdroidserver
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.docker
- python38Packages.jupyter-repo2docker
- python38Packages.moto
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.docker
- python39Packages.jupyter-repo2docker
- python39Packages.moto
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

arion:

warning: EvalError
Cannot evaluate attribute ‘arion’ in ‘/nix/store/x52gxdk45az8lfixj8hnzspplq23qxrb-nixpkgs’.
