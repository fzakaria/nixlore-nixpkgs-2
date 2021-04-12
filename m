From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tables: fix usage, add tests
Date: Mon, 12 Apr 2021 19:56:11 +0000
Message-ID: <119258.c818110677@nixpkgs.nixlore.dev>
In-Reply-To: <119258@nixpkgs.nixlore.dev>
References: <119258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119258#issuecomment-818110677
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119258` at d4684190 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  59 packages marked as broken and skipped:

- mlflow-server
- python38Packages.arviz
- python38Packages.caffe
- python38Packages.clifford
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- ...

  1 package failed to build:

- python39Packages.influxdb <https://gist.github.com/98c5fd32a4894a614ea0d481f48a9afd>

  307 packages skipped due to time constraints:

- aiodnsbrute
- apache-airflow
- backblaze-b2
- check_systemd
- checkov
- conan
- cq-editor
- csvs-to-sqlite (python38Packages.csvs-to-sqlite)
- deja-dup
- dpt-rp1-py
- ...

  32 packages built successfully:

- graph-cli
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.apptools
- python38Packages.bkcharts
- python38Packages.drms
- python38Packages.flammkuchen
- python38Packages.huggingface-hub
- python38Packages.influxdb
- python38Packages.mplfinance
- python38Packages.pandas
- python38Packages.partd
- python38Packages.phik
- python38Packages.pyezviz
- python38Packages.pytrends
- python38Packages.rapidfuzz
- python38Packages.seaborn
- python38Packages.tables
- python38Packages.tqdm
- python38Packages.vega_datasets
- python38Packages.vidstab
- python38Packages.yfinance
- python39Packages.bkcharts
- python39Packages.huggingface-hub
- python39Packages.mplfinance
- python39Packages.pandas
- python39Packages.partd
- python39Packages.pyezviz
- python39Packages.pytrends
- python39Packages.seaborn
- python39Packages.tables
- python39Packages.tqdm
- python39Packages.yfinance

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/tables/default.nix:7:3:
```
  |
7 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
