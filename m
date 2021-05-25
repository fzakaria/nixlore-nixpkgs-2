From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] python3Packages.scikit-learn: unbreak darwin
Date: Tue, 25 May 2021 19:32:25 +0000
Message-ID: <124414.c848204510@nixpkgs.nixlore.dev>
In-Reply-To: <124414@nixpkgs.nixlore.dev>
References: <124414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124414#issuecomment-848204510
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124414` at 52030b62 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  3 packages failed to build:

- python38Packages.scikit-bio <https://gist.github.com/1625dcd8f5b023b5946aa9e5a2b2f920>
- python39Packages.qiskit-ignis <https://gist.github.com/ea260b50f7821361ee99adae53eb7fb9>
- python39Packages.scikit-bio <https://gist.github.com/f91feda5be018f1e09f8d6118a59c90c>

  22 packages skipped due to time constraints:

- python38Packages.batchgenerators
- python38Packages.dask-glm
- python38Packages.graspologic
- python38Packages.hyppo
- python38Packages.nilearn
- python38Packages.pytorch-metric-learning
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.scikit-optimize
- ...

  28 packages built successfully:

- python38Packages.bayesian-optimization
- python38Packages.hdbscan
- python38Packages.hmmlearn
- python38Packages.imbalanced-learn
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.lightgbm
- python38Packages.mlrose
- python38Packages.persim
- python38Packages.ppscore
- python38Packages.pynndescent
- python38Packages.ripser
- python38Packages.scikitlearn (python38Packages.scikit-learn)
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
- python39Packages.ripser
- python39Packages.scikitlearn (python39Packages.scikit-learn)
- python39Packages.seqeval
- python39Packages.word2vec

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124414` at 52030b62 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  2 packages failed to build:

- python39Packages.hmmlearn <https://gist.github.com/39732814c66649eaaea4eb85e9a9ceac>
- python39Packages.qiskit-ignis <https://gist.github.com/daad25d6574e06e9f86c0d917a2af1de>

  27 packages skipped due to time constraints:

- python38Packages.cnvkit
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.graspologic
- python38Packages.hdbscan
- python38Packages.hyppo
- python38Packages.ignite
- python38Packages.nilearn
- python38Packages.pytorch-metric-learning
- python38Packages.qiskit
- ...

  32 packages built successfully:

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
- python38Packages.ripser
- python38Packages.scikit-bio
- python38Packages.scikitlearn (python38Packages.scikit-learn)
- python38Packages.seqeval
- python38Packages.vowpalwabbit
- python38Packages.word2vec
- python39Packages.batchgenerators
- python39Packages.bayesian-optimization
- python39Packages.imbalanced-learn
- python39Packages.kmapper
- python39Packages.lightgbm
- python39Packages.mlrose
- python39Packages.persim
- python39Packages.ppscore
- python39Packages.ripser
- python39Packages.scikit-bio
- python39Packages.scikitlearn (python39Packages.scikit-learn)
- python39Packages.seqeval
- python39Packages.vowpalwabbit
- python39Packages.word2vec
- python39Packages.xgboost

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
