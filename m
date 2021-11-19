From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.alembic: 1.7.4 -> 1.7.5
Date: Fri, 19 Nov 2021 21:28:13 +0000
Message-ID: <146656.c974484417@nixpkgs.nixlore.dev>
In-Reply-To: <146656@nixpkgs.nixlore.dev>
References: <146656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146656#issuecomment-974484417
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python38Packages.jupyterhub` doesn't pass for me as well.

Result of `nixpkgs-review pr 146656` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- mlflow-server
- privacyidea
- python38Packages.mlflow
- python38Packages.optuna
- python39Packages.mlflow
- python39Packages.optuna

  7 packages failed to build:

- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator

  37 packages built:

- apache-airflow (python39Packages.apache-airflow)
- bedup (python39Packages.bedup)
- cum
- mailman
- powerdns-admin
- python38Packages.alembic
- python38Packages.apache-airflow
- python38Packages.bedup
- python38Packages.flask_migrate
- python38Packages.ihatemoney
- python38Packages.mailman (python39Packages.mailman)
- python38Packages.oslo-db
- python38Packages.subunit2sql
- python39Packages.alembic
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.flask_migrate
- python39Packages.ihatemoney
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.mailman-hyperkitty
- python39Packages.oauthenticator
- python39Packages.oslo-db
- python39Packages.subunit2sql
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
