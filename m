From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.GitPython: 3.1.18 -> 3.1.20
Date: Fri, 06 Aug 2021 08:13:55 +0000
Message-ID: <132505.c894088091@nixpkgs.nixlore.dev>
In-Reply-To: <132505@nixpkgs.nixlore.dev>
References: <132505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132505#issuecomment-894088091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 132505` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- invoice2data
- mlflow-server
- python38Packages.mlflow
- python39Packages.mlflow

  13 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- aws-sam-cli: log was empty
- checkov: log was empty
- csvs-to-sqlite: log was empty
- home-assistant: log was empty
- portmod: log was empty
- python38Packages.apache-airflow: log was empty
- python38Packages.csvs-to-sqlite: log was empty
- python38Packages.jupyterlab-git: log was empty
- python38Packages.nbdime: log was empty
- python39Packages.apache-airflow: log was empty
- python39Packages.jupyterlab-git: log was empty
- python39Packages.nbdime: log was empty

  1 package failed to build and are new build failure:

- (python39Packages.csvs-to-sqlite): log was empty

81 packages built:

- agda-pkg
- backblaze-b2
- dvc
- dvc-with-remotes
- fdroidserver
- freecad
- git-annex-remote-googledrive
- git-repo-updater
- git-up
- home-assistant-cli
- legit
- mathlibtools (python39Packages.mathlibtools)
- opentimestamps-client
- paperless
- python38Packages.GitPython
- python38Packages.aio-georss-client
- python38Packages.aio-georss-gdacs
- python38Packages.angr
- python38Packages.angrop
- python38Packages.bandit
- python38Packages.cccolutils
- python38Packages.dateparser
- python38Packages.flask-common
- python38Packages.georss-client
- python38Packages.georss-generic-client
- python38Packages.georss-ign-sismologia-client
- python38Packages.georss-ingv-centro-nazionale-terremoti-client
- python38Packages.georss-nrcan-earthquakes-client
- python38Packages.georss-qld-bushfire-alert-client
- python38Packages.georss-tfs-incidents-client
- python38Packages.georss-wa-dfes-client
- python38Packages.git-sweep
- python38Packages.jupytext
- python38Packages.mathlibtools
- python38Packages.maya
- python38Packages.opentimestamps
- python38Packages.py-desmume
- python38Packages.python-binance
- python38Packages.secure
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python38Packages.stytra
- python38Packages.tern
- python38Packages.tilequant
- python39Packages.GitPython
- python39Packages.aio-georss-client
- python39Packages.aio-georss-gdacs
- python39Packages.angr
- python39Packages.angrop
- python39Packages.bandit
- python39Packages.cccolutils
- python39Packages.dateparser
- python39Packages.flask-common
- python39Packages.georss-client
- python39Packages.georss-generic-client
- python39Packages.georss-ign-sismologia-client
- python39Packages.georss-ingv-centro-nazionale-terremoti-client
- python39Packages.georss-nrcan-earthquakes-client
- python39Packages.georss-qld-bushfire-alert-client
- python39Packages.georss-tfs-incidents-client
- python39Packages.georss-wa-dfes-client
- python39Packages.git-sweep
- python39Packages.jupytext
- python39Packages.maya
- python39Packages.opentimestamps
- python39Packages.py-desmume
- python39Packages.python-binance
- python39Packages.secure
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- python39Packages.stytra
- python39Packages.tern
- python39Packages.tilequant
- skytemple
- snakemake
- terraform-compliance
- transifex-client
- trufflehog
- webmacs
