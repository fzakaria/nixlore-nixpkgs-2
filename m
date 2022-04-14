From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaxlib: fixed build with newer bazel version
Date: Thu, 14 Apr 2022 22:56:48 +0000
Message-ID: <168716.c1099700727@nixpkgs.nixlore.dev>
In-Reply-To: <168716@nixpkgs.nixlore.dev>
References: <168716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168716#issuecomment-1099700727
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 168716` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python310Packages.augmax
- python310Packages.dm-haiku
- python39Packages.dm-haiku
- python39Packages.elegy
- python39Packages.flax
- python39Packages.optax
- python39Packages.treex

  15 packages built:

- python310Packages.chex
- python310Packages.jax
- python310Packages.jaxlib (python310Packages.jaxlibWithoutCuda)
- python310Packages.jmp
- python310Packages.objax
- python310Packages.treeo
- python39Packages.augmax
- python39Packages.chex
- python39Packages.jax
- python39Packages.jaxlib (python39Packages.jaxlibWithoutCuda)
- python39Packages.jaxlibWithCuda
- python39Packages.jmp
- python39Packages.objax
- python39Packages.tensorflow-datasets
- python39Packages.treeo
