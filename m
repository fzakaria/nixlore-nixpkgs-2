From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 09:30:46 +0000
Message-ID: <222273.c1479203075@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1479203075
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 222273 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  75 packages failed to build:

- easyocr (python310Packages.easyocr)
- easyocr.dist (python310Packages.easyocr.dist)
- khoj
- khoj.dist
- ocamlPackages.torch
- openai-full
- openai-full.dist
- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.deepdish
- python310Packages.deepdish.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.ezyrb
- python310Packages.ezyrb.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.flammkuchen
- python310Packages.flammkuchen.dist
- python310Packages.grad-cam
- python310Packages.grad-cam.dist
- python310Packages.pandas-stubs
- python310Packages.pandas-stubs.dist
- python310Packages.pydmd
- python310Packages.pydmd.dist
- python310Packages.pymanopt
- python310Packages.pymanopt.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-metric-learning.dist
- python310Packages.pywick
- python310Packages.pywick.dist
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-machine-learning.dist
- python310Packages.qiskit.dist
- python310Packages.sentence-transformers
- python310Packages.sentence-transformers.dist
- python310Packages.sfepy
- python310Packages.sfepy.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.skorch
- python310Packages.skorch.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.slicer
- python310Packages.slicer.dist
- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.stytra
- python310Packages.stytra.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python310Packages.timm
- python310Packages.timm.dist
- python310Packages.torchWithRocm
- python310Packages.torchWithRocm.dev
- python310Packages.torchWithRocm.dist
- python310Packages.torchWithRocm.lib
- python310Packages.torchinfo
- python310Packages.torchinfo.dist
- python310Packages.treex
- python310Packages.treex.dist

  83 packages built:

- larynx-train (python310Packages.larynx-train)
- larynx-train.dist (python310Packages.larynx-train.dist)
- openai-whisper (python310Packages.openai-whisper)
- openai-whisper.dist (python310Packages.openai-whisper.dist)
- pianotrans
- pianotrans.dist
- python310Packages.apptools
- python310Packages.apptools.dist
- python310Packages.blosc2
- python310Packages.blosc2.dist
- python310Packages.boxx
- python310Packages.boxx.dist
- python310Packages.bpycv
- python310Packages.bpycv.dist
- python310Packages.clip
- python310Packages.clip.dist
- python310Packages.deepwave
- python310Packages.deepwave.dist
- python310Packages.envisage
- python310Packages.envisage.dist
- python310Packages.ignite
- python310Packages.ignite.dist
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.mayavi
- python310Packages.mayavi.dist
- python310Packages.monai
- python310Packages.monai.dist
- python310Packages.nianet
- python310Packages.nianet.dist
- python310Packages.openai-triton
- python310Packages.openai-triton.dist
- python310Packages.piano-transcription-inference
- python310Packages.piano-transcription-inference.dist
- python310Packages.pyro-ppl
- python310Packages.pyro-ppl.dist
- python310Packages.pytorch-lightning
- python310Packages.pytorch-lightning.dist
- python310Packages.pytorch-pfn-extras
- python310Packages.pytorch-pfn-extras.dist
- python310Packages.rising
- python310Packages.rising.dist
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.stanza
- python310Packages.stanza.dist
- python310Packages.tables
- python310Packages.tables.dist
- python310Packages.tensorboardx
- python310Packages.tensorboardx.dist
- python310Packages.test-tube
- python310Packages.test-tube.dist
- python310Packages.tiny-cuda-nn
- python310Packages.torch (python310Packages.torchWithCuda ,python310Packages.torchWithoutRocm)
- python310Packages.torch-tb-profiler
- python310Packages.torch-tb-profiler.dist
- python310Packages.torch.dev (python310Packages.torchWithCuda.dev ,python310Packages.torchWithoutRocm.dev)
- python310Packages.torch.dist (python310Packages.torchWithCuda.dist ,python310Packages.torchWithoutRocm.dist)
- python310Packages.torch.lib (python310Packages.torchWithCuda.lib ,python310Packages.torchWithoutRocm.lib)
- python310Packages.torchWithoutCuda
- python310Packages.torchWithoutCuda.dev
- python310Packages.torchWithoutCuda.dist
- python310Packages.torchWithoutCuda.lib
- python310Packages.torchgpipe
- python310Packages.torchgpipe.dist
- python310Packages.torchlibrosa
- python310Packages.torchlibrosa.dist
- python310Packages.torchmetrics
- python310Packages.torchmetrics.dist
- python310Packages.torchvision
- python310Packages.torchvision.dist
- python310Packages.trainer
- python310Packages.trainer.dist
- python310Packages.ttach
- python310Packages.ttach.dist
- python310Packages.wandb
- python310Packages.wandb.dist
- python310Packages.zcs
- python310Packages.zcs.dist
- python311Packages.openai-triton
- python311Packages.openai-triton.dist
- tts
- tts.dist
