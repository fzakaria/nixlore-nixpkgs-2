From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for darwin
Date: Tue, 09 Nov 2021 19:27:36 +0000
Message-ID: <145149.r801736286@nixpkgs.nixlore.dev>
In-Reply-To: <145149@nixpkgs.nixlore.dev>
References: <145149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145149#pullrequestreview-801736286
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 145149` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.einops
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.tensorflow-probability
- python39Packages.arviz
- python39Packages.einops
- python39Packages.graph_nets
- python39Packages.mask-rcnn
- python39Packages.optuna
- python39Packages.pymc3
- python39Packages.rl-coach
- python39Packages.tensorflow-probability
- tts

  13 packages built:

- libtensorflow
- python38Packages.baselines
- python38Packages.edward
- python38Packages.scikit-tda
- python38Packages.tensorflow (python38Packages.tensorflow-build ,python38Packages.tensorflow-build_2 ,python38Packages.tensorflowWithoutCuda ,python38Packages.tensorflow_2)
- python38Packages.tflearn
- python38Packages.umap-learn
- python39Packages.baselines
- python39Packages.edward
- python39Packages.scikit-tda
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflow-build_2 ,python39Packages.tensorflowWithoutCuda ,python39Packages.tensorflow_2)
- python39Packages.tflearn
- python39Packages.umap-learn

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
