From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: 0.7.1 -> 0.8.0
Date: Fri, 23 Sep 2022 18:09:47 +0000
Message-ID: <192652.c1256522837@nixpkgs.nixlore.dev>
In-Reply-To: <192652@nixpkgs.nixlore.dev>
References: <192652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192652#issuecomment-1256522837
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192652` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pymc3
- python39Packages.pymc3

  8 packages failed to build:

- python310Packages.distrax => broken in master
- python310Packages.dm-sonnet => broken in master #192655
- python310Packages.elegy => ERROR: Package 'elegy' requires a different Python: 3.10.6<3.10,>=3.7'
- python310Packages.rlax => depends on python310Packages.distrax
- python39Packages.distrax
- python39Packages.dm-sonnet #192655
- python39Packages.elegy
- python39Packages.rlax => depends on python39Packages.distrax

  38 packages built:

- python310Packages.aeppl
- python310Packages.aesara
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.chex
- python310Packages.dalle-mini
- python310Packages.dm-haiku
- python310Packages.etils
- python310Packages.flax
- python310Packages.jax
- python310Packages.jmp
- python310Packages.numpyro
- python310Packages.objax
- python310Packages.optax
- python310Packages.pymc
- python310Packages.tensorflow-datasets
- python310Packages.treeo
- python310Packages.treex
- python310Packages.vqgan-jax
- python39Packages.aeppl
- python39Packages.aesara
- python39Packages.arviz
- python39Packages.augmax
- python39Packages.chex
- python39Packages.dalle-mini
- python39Packages.dm-haiku
- python39Packages.etils
- python39Packages.flax
- python39Packages.jax
- python39Packages.jmp
- python39Packages.numpyro
- python39Packages.objax
- python39Packages.optax
- python39Packages.pymc
- python39Packages.tensorflow-datasets
- python39Packages.treeo
- python39Packages.treex
- python39Packages.vqgan-jax
