From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 12 May 2021 08:32:29 +0000
Message-ID: <122687.c839579858@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-839579858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122687` at 9213eab5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- python38Packages.cnvkit
- python38Packages.dask-ml
- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.ignite
- python38Packages.mlxtend
- python38Packages.optuna
- python38Packages.osmnx
- python38Packages.pygbm
- python38Packages.shap
- ...

  6 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/cfce5bb1283a09c7cca72281ebedc9b3>
- python38Packages.qiskit-aqua <https://gist.github.com/6c2d5a085751715745933da3d73c0eaf>
- python38Packages.scikit-bio <https://gist.github.com/2483fc2d9107086158f2496ee5154eec>
- python39Packages.qiskit <https://gist.github.com/e35acaa20fb27b4a5e20d35249cb66d9>
- python39Packages.qiskit-aqua <https://gist.github.com/e6c5a19a06c3a5749e3e433273c8c342>
- python39Packages.scikit-bio <https://gist.github.com/8a342bb206683289dd56692a1242def8>

  15 packages skipped due to time constraints:

- python38Packages.dask-glm
- python38Packages.graspologic
- python38Packages.hdbscan
- python38Packages.hyppo
- python38Packages.nilearn
- python38Packages.pytorch-metric-learning
- python38Packages.scikit-optimize
- python38Packages.scikit-tda
- python38Packages.umap-learn
- python39Packages.dask-glm
- ...

  30 packages built successfully:

- python38Packages.batchgenerators
- python38Packages.bayesian-optimization
- python38Packages.hmmlearn
- python38Packages.imbalanced-learn
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.lightgbm
- python38Packages.mlrose
- python38Packages.persim
- python38Packages.ppscore
- python38Packages.pynndescent
- python38Packages.qiskit-ignis
- python38Packages.ripser
- python38Packages.scikitlearn
- python38Packages.seqeval
- python38Packages.word2vec
- python39Packages.batchgenerators
- python39Packages.bayesian-optimization
- python39Packages.hmmlearn
- python39Packages.imbalanced-learn
- python39Packages.kmapper
- python39Packages.lightgbm
- python39Packages.mlrose
- python39Packages.persim
- python39Packages.ppscore
- python39Packages.qiskit-ignis
- python39Packages.ripser
- python39Packages.scikitlearn
- python39Packages.seqeval
- python39Packages.word2vec

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/scikitlearn/default.nix:95:5:
```
   |
95 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/scikitlearn/default.nix:86:0:
```
   |
86 |     description = "A set of python modules for machine learning and data mining";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122687` at 9213eab5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.mlxtend
- python38Packages.optuna
- python38Packages.osmnx
- python38Packages.pygbm
- python38Packages.shap
- python38Packages.sklearn-deap
- python38Packages.skorch
- python38Packages.textacy
- ...

  1 package failed to build:

- python39Packages.hdbscan <https://gist.github.com/8cb10fc47fe0cd48796cec497585e420>

  21 packages skipped due to time constraints:

- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.graspologic
- python38Packages.hdbscan
- python38Packages.hyppo
- python38Packages.ignite
- python38Packages.nilearn
- python38Packages.pytorch-metric-learning
- python38Packages.scikit-optimize
- python38Packages.scikit-tda
- ...

  39 packages built successfully:

- python38Packages.batchgenerators
- python38Packages.bayesian-optimization
- python38Packages.cnvkit
- python38Packages.hmmlearn
- python38Packages.imbalanced-learn
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.lightgbm
- python38Packages.mlrose
- python38Packages.persim
- python38Packages.ppscore
- python38Packages.pynndescent
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.ripser
- python38Packages.scikit-bio
- python38Packages.scikitlearn
- python38Packages.seqeval
- python38Packages.vowpalwabbit
- python38Packages.word2vec
- python39Packages.batchgenerators
- python39Packages.bayesian-optimization
- python39Packages.cnvkit
- python39Packages.hmmlearn
- python39Packages.imbalanced-learn
- python39Packages.kmapper
- python39Packages.lightgbm
- python39Packages.mlrose
- python39Packages.persim
- python39Packages.ppscore
- python39Packages.qiskit-ignis
- python39Packages.ripser
- python39Packages.scikit-bio
- python39Packages.scikitlearn
- python39Packages.seqeval
- python39Packages.vowpalwabbit
- python39Packages.word2vec
- tebreak

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/scikitlearn/default.nix:95:5:
```
   |
95 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
