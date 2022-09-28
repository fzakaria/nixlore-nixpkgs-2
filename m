From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] python3Packages.tensorflow, tensorflow-bin: 2.8.0 -> 2.8.1
Date: Wed, 28 Sep 2022 11:03:38 +0000
Message-ID: <192912.c1260742176@nixpkgs.nixlore.dev>
In-Reply-To: <192912@nixpkgs.nixlore.dev>
References: <192912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192912#issuecomment-1260742176
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, that evaluation was a bit fuzzy due to one of my builders not being new enough for building ML things.

> /nix/store/3b0i6992k56lzqpndnhim5pbr3wnfnjx-stdenv-linux/setup: line 1379:    86 Illegal instruction     (core dumped) nosetests -v -w tests

---

Result of `nixpkgs-review pr 192912` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.optuna
- python310Packages.rl-coach
- python39Packages.optuna
- python39Packages.rl-coach

  14 packages failed to build:

- python310Packages.arviz
- python310Packages.augmax
- python310Packages.dm-haiku
- python310Packages.einops
- python310Packages.pymc3
- python310Packages.xarray-einstats
- python39Packages.arviz
- python39Packages.augmax
- python39Packages.einops
- python39Packages.elegy
- python39Packages.pymc3
- python39Packages.tensorflowWithCuda
- python39Packages.treex
- python39Packages.xarray-einstats

  28 packages built:

- gpt2tc
- libtensorflow
- python310Packages.baselines
- python310Packages.edward
- python310Packages.gpt-2-simple
- python310Packages.mask-rcnn
- python310Packages.pot
- python310Packages.scikit-tda
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-probability
- python310Packages.tflearn
- python310Packages.umap-learn
- python39Packages.baselines
- python39Packages.dm-haiku
- python39Packages.edward
- python39Packages.flax
- python39Packages.gpt-2-simple
- python39Packages.mask-rcnn
- python39Packages.optax
- python39Packages.pot
- python39Packages.scikit-tda
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflowWithoutCuda)
- python39Packages.tensorflow-bin
- python39Packages.tensorflow-datasets
- python39Packages.tensorflow-probability
- python39Packages.tflearn
- python39Packages.umap-learn
- tts
