From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.threadpoolctl: 2.1.0 -> 2.2.0
Date: Sun, 08 Aug 2021 02:47:57 +0000
Message-ID: <133074.c894734279@nixpkgs.nixlore.dev>
In-Reply-To: <133074@nixpkgs.nixlore.dev>
References: <133074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133074#issuecomment-894734279
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133074` at 4ce82097 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python38Packages.cnvkit
- python38Packages.dask-ml
- python38Packages.dask-xgboost
- python38Packages.ignite
- python38Packages.textacy
- python39Packages.cnvkit
- python39Packages.dask-ml
- python39Packages.dask-xgboost
- python39Packages.ignite
- python39Packages.textacy

  17 packages failed to build:

- python38Packages.hmmlearn <https://gist.github.com/2f31d39d68645314e1964ede6e84c067>
- python38Packages.imbalanced-learn <https://gist.github.com/491a5bf22385d6848aab740f91b7e744>
- python38Packages.kmapper <https://gist.github.com/ee74460468395e755147be7932c3236d>
- python38Packages.mlxtend <https://gist.github.com/d0f9ef6ed6268befa8ee65a517729c13>
- python38Packages.pygbm <https://gist.github.com/915fd2894de1c23e73ca60a51833022c>
- python38Packages.sklearn-deap <https://gist.github.com/172fb2f0830a615df20480940fddcdeb>
- python39Packages.hmmlearn <https://gist.github.com/13ec4c7cb3693064afb92bbc957508bc>
- python39Packages.imbalanced-learn <https://gist.github.com/36978f94247d743a6e28cb4a493ea1af>
- python39Packages.kmapper <https://gist.github.com/7fd7554671ce29eb16fd2e6376bebfda>
- python39Packages.mlxtend <https://gist.github.com/a5fc34d696cd79b6c558a7180ddc6424>
- python39Packages.pygbm <https://gist.github.com/a683f66720a3970cd2e55c2fb823796f>
- python39Packages.qiskit <https://gist.github.com/e473dff82854348561a48e4c326c6653>
- python39Packages.qiskit-aqua <https://gist.github.com/4eb418175a6ef3bd1786ea299a935d06>
- python39Packages.qiskit-ignis <https://gist.github.com/3c69d844f49d9a8057f218bfea2bd5a0>
- python39Packages.scikit-tda <https://gist.github.com/821d57052b1ef9266e5d0eafb3e8d488>
- python39Packages.sklearn-deap <https://gist.github.com/a69da419237b4e7821237044542f86f5>
- python39Packages.umap-learn <https://gist.github.com/c204afb47610f439540cf339fa460168>

  28 packages skipped due to time constraints:

- python38Packages.dask-glm
- python38Packages.graspologic
- python38Packages.nilearn
- python38Packages.optuna
- python38Packages.osmnx
- python38Packages.pytorch-metric-learning
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.rising
- ...

  32 packages built successfully:

- python38Packages.batchgenerators
- python38Packages.bayesian-optimization
- python38Packages.hdbscan
- python38Packages.hyppo
- python38Packages.librosa
- python38Packages.lightgbm
- python38Packages.mlrose
- python38Packages.persim
- python38Packages.ppscore
- python38Packages.pynndescent
- python38Packages.ripser
- python38Packages.scikit-learn
- python38Packages.seqeval
- python38Packages.threadpoolctl
- python38Packages.vowpalwabbit
- python38Packages.word2vec
- python39Packages.batchgenerators
- python39Packages.bayesian-optimization
- python39Packages.hdbscan
- python39Packages.hyppo
- python39Packages.librosa
- python39Packages.lightgbm
- python39Packages.mlrose
- python39Packages.persim
- python39Packages.ppscore
- python39Packages.pynndescent
- python39Packages.ripser
- python39Packages.scikit-learn
- python39Packages.seqeval
- python39Packages.threadpoolctl
- python39Packages.vowpalwabbit
- python39Packages.word2vec

  1 suggestion:

- warning: unused-argument

Unused argument: `flit`.
Near pkgs/development/python-modules/threadpoolctl/default.nix:5:3:
```
  |
5 | , flit
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
