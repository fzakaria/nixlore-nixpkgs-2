From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Thu, 17 Jun 2021 01:24:29 +0000
Message-ID: <125328.r685789477@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#pullrequestreview-685789477
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 125328 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  12 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.tensorflow-probability
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.rl-coach
- python39Packages.tensorflow-probability    17 packages failed to build:

- gpt2tc
- python38Packages.baselines
- python38Packages.edward
- python38Packages.mask-rcnn
- python38Packages.scikit-tda
- python38Packages.tensorflow (python38Packages.tensorflow-build ,python38Packages.tensorflow-build_2 ,python38Packages.tensorflowWithoutCuda ,python38Packages.tensorflow_2)
- python38Packages.tensorflow-bin (python38Packages.tensorflow-bin_2)
- python38Packages.tensorflowWithCuda
- python38Packages.tflearn
- python38Packages.umap-learn
- python39Packages.baselines
- python39Packages.edward
- python39Packages.mask-rcnn
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflow-build_2 ,python39Packages.tensorflowWithoutCuda ,python39Packages.tensorflow_2)
- python39Packages.tensorflowWithCuda
- python39Packages.tflearn
- tts

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
