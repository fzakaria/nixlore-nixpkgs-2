From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaFlags: rewrite to capture all architectures and fix NixOS#215436
Date: Fri, 24 Feb 2023 22:24:37 +0000
Message-ID: <217367.c1444596674@nixpkgs.nixlore.dev>
In-Reply-To: <217367@nixpkgs.nixlore.dev>
References: <217367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217367#issuecomment-1444596674
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217367` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python310Packages.distrax
- python310Packages.mask-rcnn
- python310Packages.optuna
- python310Packages.rl-coach
- python310Packages.rlax

  10 packages failed to build:

- python310Packages.dalle-mini
- python310Packages.dm-sonnet
- python310Packages.elegy
- python310Packages.flax
- python310Packages.pymanopt
- python310Packages.scikit-tda
- python310Packages.tensorflow-datasets
- python310Packages.tensorflowWithCuda
- python310Packages.treex
- python310Packages.vqgan-jax

  18 packages built:

- gpt2tc
- libtensorflow
- magma (magma-cuda)
- python310Packages.baselines
- python310Packages.edward
- python310Packages.gpt-2-simple
- python310Packages.jaxlibWithCuda
- python310Packages.n3fit
- python310Packages.pot
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-probability
- python310Packages.tflearn
- python310Packages.torchWithCuda
- python310Packages.trfl
- python310Packages.umap-learn
- python311Packages.jaxlibWithCuda
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
- tts
