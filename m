From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Tue, 22 Mar 2022 05:56:22 +0000
Message-ID: <163924.c1074769197@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#issuecomment-1074769197
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 163924` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- bazel-watcher
- bazel_0_29
- bazel_1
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

  2 packages failed to build:

- bazel
- gtkd

  10 packages built:

- Literate
- bazel_4
- dtools
- dub
- elasticsearch
- ldc
- mspds-bin
- powershell
- rund
- ssm-session-manager-plugin
