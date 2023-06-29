From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 29 Jun 2023 15:08:14 +0000
Message-ID: <227145.c1613351749@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1613351749
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 227145` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.flax
- python310Packages.flax.dist
- python310Packages.mask-rcnn
- python310Packages.mask-rcnn.dist
- python310Packages.optuna
- python310Packages.optuna.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.scikit-tda
- python310Packages.scikit-tda.dist
- python310Packages.treex
- python310Packages.treex.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist

  18 packages failed to build:

- frigate
- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.numpyro
- python310Packages.numpyro.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.dm-haiku.testsout
- python311Packages.jmp
- python311Packages.jmp.dist

  127 packages built:

- bazel-watcher
- envoy
- gpt2tc
- libretranslate (python310Packages.libretranslate)
- libretranslate.dist (python310Packages.libretranslate.dist)
- libtensorflow (libtensorflow.python)
- openai-full
- openai-full.dist
- pomerium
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
- python310Packages.baselines
- python310Packages.baselines.dist
- python310Packages.blackjax
- python310Packages.blackjax.dist
- python310Packages.chex
- python310Packages.chex.dist
- python310Packages.cleanlab
- python310Packages.cleanlab.dist
- python310Packages.ctranslate2
- python310Packages.ctranslate2.dist
- python310Packages.dm-haiku
- python310Packages.dm-haiku.dist
- python310Packages.dm-haiku.testsout
- python310Packages.edward
- python310Packages.edward.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.gpt-2-simple
- python310Packages.gpt-2-simple.dist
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
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.ml-dtypes
- python310Packages.ml-dtypes.dist
- python310Packages.n3fit
- python310Packages.n3fit.dist
- python310Packages.objax
- python310Packages.objax.dist
- python310Packages.optax
- python310Packages.optax.dist
- python310Packages.optax.testsout
- python310Packages.pot
- python310Packages.pot.dist
- python310Packages.pytensor
- python310Packages.pytensor.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow-bin
- python310Packages.tensorflow-bin.dist
- python310Packages.tensorflow.dist (python310Packages.tensorflow-build.dist ,python310Packages.tensorflowWithoutCuda.dist)
- python310Packages.tensorflow-probability
- python310Packages.tensorflow-probability.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python310Packages.tflearn
- python310Packages.tflearn.dist
- python310Packages.translatehtml
- python310Packages.translatehtml.dist
- python310Packages.treeo
- python310Packages.treeo.dist
- python310Packages.trfl
- python310Packages.trfl.dist
- python310Packages.umap-learn
- python310Packages.umap-learn.dist
- python310Packages.wandb
- python310Packages.wandb.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.jax
- python311Packages.jax.dist
- python311Packages.jaxlib (python311Packages.jaxlib-build ,python311Packages.jaxlibWithoutCuda)
- python311Packages.jaxlib.dist (python311Packages.jaxlib-build.dist ,python311Packages.jaxlibWithoutCuda.dist)
- python311Packages.jaxlibWithCuda
- python311Packages.jaxlibWithCuda.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.ml-dtypes
- python311Packages.ml-dtypes.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python311Packages.treeo
- python311Packages.treeo.dist
- tts
- tts.dist
- verible
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
