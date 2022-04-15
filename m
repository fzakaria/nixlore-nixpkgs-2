From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaxlib: fixed build with newer bazel version
Date: Fri, 15 Apr 2022 15:14:56 +0000
Message-ID: <168716.c1100168820@nixpkgs.nixlore.dev>
In-Reply-To: <168716@nixpkgs.nixlore.dev>
References: <168716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168716#issuecomment-1100168820
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 168716` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- python310Packages.augmax: log was empty
- python310Packages.dm-haiku: log was empty
- python39Packages.elegy: log was empty
- python39Packages.flax: log was empty
- python39Packages.treex: log was empty

16 packages built:

- python310Packages.chex
- python310Packages.jax
- python310Packages.jaxlib (python310Packages.jaxlib-build ,python310Packages.jaxlibWithoutCuda)
- python310Packages.jmp
- python310Packages.objax
- python310Packages.treeo
- python39Packages.augmax
- python39Packages.chex
- python39Packages.dm-haiku
- python39Packages.jax
- python39Packages.jaxlib (python39Packages.jaxlib-build ,python39Packages.jaxlibWithoutCuda)
- python39Packages.jaxlibWithCuda
- python39Packages.jmp
- python39Packages.objax
- python39Packages.optax
- python39Packages.treeo
