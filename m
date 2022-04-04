From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: enable static and USING_SECURE_MEMORY
Date: Mon, 04 Apr 2022 21:50:44 +0000
Message-ID: <166415.c1088047083@nixpkgs.nixlore.dev>
In-Reply-To: <166415@nixpkgs.nixlore.dev>
References: <166415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166415#issuecomment-1088047083
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 166415` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- domoticz
- libtensorflow
- python39Packages.augmax
- python39Packages.baselines
- python39Packages.dm-haiku
- python39Packages.edward
- python39Packages.einops
- python39Packages.elegy
- python39Packages.flax
- python39Packages.optax
- python39Packages.optuna
- python39Packages.rl-coach
- python39Packages.scikit-tda
- python39Packages.tensorflow
- python39Packages.tensorflow-datasets
- python39Packages.tensorflow-probability
- python39Packages.tensorflowWithoutCuda
- python39Packages.tflearn
- python39Packages.treex
- python39Packages.umap-learn

  11 packages failed to build:

- python310Packages.chex
- python310Packages.jax
- python310Packages.jaxlib (python310Packages.jaxlibWithoutCuda)
- python310Packages.jmp
- python310Packages.treeo
- python39Packages.chex
- python39Packages.jax
- python39Packages.jaxlib (python39Packages.jaxlibWithoutCuda)
- python39Packages.jmp
- python39Packages.objax
- python39Packages.treeo

  5 packages built:

- drogon
- jsoncpp
- libpulsar
- minetest
- minetestserver
