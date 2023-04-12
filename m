From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 12:27:49 +0000
Message-ID: <225661.c1505189340@nixpkgs.nixlore.dev>
In-Reply-To: <225661@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#issuecomment-1505189340
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 225661 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages failed to build:

- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python310Packages.numpyro
- python310Packages.numpyro.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.pytensor
- python310Packages.pytensor.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.dm-haiku.testsout
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist

  39 packages built:

- python310Packages.aeppl
- python310Packages.aeppl.dist
- python310Packages.aesara
- python310Packages.aesara.dist
- python310Packages.augmax
- python310Packages.augmax.dist
- python310Packages.chex
- python310Packages.chex.dist
- python310Packages.dm-haiku
- python310Packages.dm-haiku.dist
- python310Packages.dm-haiku.testsout
- python310Packages.jax
- python310Packages.jax.dist
- python310Packages.jaxlib (python310Packages.jaxlib-build ,python310Packages.jaxlibWithCuda)
- python310Packages.jaxlib.dist (python310Packages.jaxlib-build.dist ,python310Packages.jaxlibWithCuda.dist)
- python310Packages.jmp
- python310Packages.jmp.dist
- python310Packages.objax
- python310Packages.objax.dist
- python310Packages.optax
- python310Packages.optax.dist
- python310Packages.optax.testsout
- python310Packages.tensorflow-bin
- python310Packages.tensorflow-bin.dist
- python310Packages.treeo
- python310Packages.treeo.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithCuda.dist)
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python311Packages.treeo
- python311Packages.treeo.dist
