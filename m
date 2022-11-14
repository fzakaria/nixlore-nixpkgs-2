From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix aarch64-darwin build
Date: Mon, 14 Nov 2022 10:38:43 +0000
Message-ID: <193589.r1178827288@nixpkgs.nixlore.dev>
In-Reply-To: <193589@nixpkgs.nixlore.dev>
References: <193589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193589#pullrequestreview-1178827288
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 193589` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  41 packages marked as broken and skipped:

- bashSnippets
- bitcoin-abc
- bitcoind-abc
- lean2
- netdata
- python310Packages.bpycv
- python310Packages.dalle-mini
- python310Packages.distrax
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.flax
- python310Packages.mask-rcnn
- python310Packages.optuna
- python310Packages.pymanopt
- python310Packages.rl-coach
- python310Packages.rlax
- python310Packages.scikit-tda
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-probability
- python310Packages.treex
- python310Packages.trfl
- python310Packages.vqgan-jax
- python39Packages.bpycv
- python39Packages.dalle-mini
- python39Packages.distrax
- python39Packages.dm-sonnet
- python39Packages.elegy
- python39Packages.flax
- python39Packages.mask-rcnn
- python39Packages.optuna
- python39Packages.pymanopt
- python39Packages.rl-coach
- python39Packages.rlax
- python39Packages.scikit-tda
- python39Packages.tensorflow-datasets
- python39Packages.tensorflow-probability
- python39Packages.treex
- python39Packages.trfl
- python39Packages.vqgan-jax
- qemu_full
- tts

  15 packages failed to build:

- libtensorflow
- python310Packages.baselines
- python310Packages.edward
- python310Packages.gpt-2-simple
- python310Packages.pot
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tflearn
- python310Packages.umap-learn
- python39Packages.baselines
- python39Packages.edward
- python39Packages.gpt-2-simple
- python39Packages.pot
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflowWithoutCuda)
- python39Packages.tflearn
- python39Packages.umap-learn

  9 packages built:

- acme-sh
- bind
- dgraph
- dig (dnsutils)
- host
- inxi
- jemalloc
- openvdb
- twa
