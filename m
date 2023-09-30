From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ml-dtypes: fix build on aarch64-darwin
Date: Sat, 30 Sep 2023 12:24:45 +0000
Message-ID: <258084.r1651688750@nixpkgs.nixlore.dev>
In-Reply-To: <258084@nixpkgs.nixlore.dev>
References: <258084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258084#pullrequestreview-1651688750
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you @samuela for fixing that :)

No regression on linux x86 -> Good for me !

Result of `nixpkgs-review pr 258084` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages marked as broken and skipped:

- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.flax
- python310Packages.flax.dist
- python310Packages.numpyro
- python310Packages.numpyro.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python310Packages.treeo
- python310Packages.treeo.dist
- python310Packages.treex
- python310Packages.treex.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.treeo
- python311Packages.treeo.dist
- python311Packages.treex
- python311Packages.treex.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist

  4 packages failed to build:

- python310Packages.equinox
- python310Packages.equinox.dist
- python310Packages.pytensor
- python310Packages.pytensor.dist

  102 packages built:

- libretranslate (python310Packages.libretranslate)
- libretranslate.dist (python310Packages.libretranslate.dist)
- python310Packages.aeppl
- python310Packages.aeppl.dist
- python310Packages.aesara
- python310Packages.aesara.dist
- python310Packages.argos-translate-files
- python310Packages.argos-translate-files.dist
- python310Packages.argostranslate
- python310Packages.argostranslate.dist
- python310Packages.augmax
- python310Packages.augmax.dist
- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.chex
- python310Packages.chex.dist
- python310Packages.ctranslate2
- python310Packages.ctranslate2.dist
- python310Packages.dm-haiku
- python310Packages.dm-haiku.dist
- python310Packages.dm-haiku.testsout
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.gymnasium
- python310Packages.gymnasium.dist
- python310Packages.jax
- python310Packages.jax.dist
- python310Packages.jaxlib (python310Packages.jaxlib-build ,python310Packages.jaxlibWithoutCuda)
- python310Packages.jaxlib-bin
- python310Packages.jaxlib-bin.dist
- python310Packages.jaxlib.dist (python310Packages.jaxlib-build.dist ,python310Packages.jaxlibWithoutCuda.dist)
- python310Packages.jaxlibWithCuda
- python310Packages.jaxlibWithCuda.dist
- python310Packages.jaxopt
- python310Packages.jaxopt.dist
- python310Packages.jmp
- python310Packages.jmp.dist
- python310Packages.ml-dtypes
- python310Packages.ml-dtypes.dist
- python310Packages.objax
- python310Packages.objax.dist
- python310Packages.optax
- python310Packages.optax.dist
- python310Packages.optax.testsout
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.tensorflow-bin
- python310Packages.tensorflow-bin.dist
- python310Packages.translatehtml
- python310Packages.translatehtml.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.dm-haiku.testsout
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithoutCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithoutCuda.dist)
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.jmp
- python311Packages.jmp.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.ml-dtypes
- python311Packages.ml-dtypes.dist
- python311Packages.objax
- python311Packages.objax.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.tensorflow-bin
- python311Packages.tensorflow-bin.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
