From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: 1.12.1 -> 1.13.0
Date: Tue, 29 Nov 2022 17:49:50 +0000
Message-ID: <202769.c1331053326@nixpkgs.nixlore.dev>
In-Reply-To: <202769@nixpkgs.nixlore.dev>
References: <202769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202769#issuecomment-1331053326
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202769` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

`functorch` needs to be removed as discussed. `pytorch-lightning` is broken due to something unrelated but probably needs an upgrade. `torchinfo` looks like it needs an upgrade too. `pymanopt` builds but doesn't pass tests, the failures look unrelated.

The basic pytorch tests pass, including the CUDA suite and functorch stuff. So aside from those nits above this should be good to merge.

  6 packages marked as broken and skipped:

- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.skorch
- python39Packages.qiskit
- python39Packages.qiskit-machine-learning
- python39Packages.skorch

  7 packages failed to build:

- python310Packages.functorch
- python310Packages.pymanopt
- python310Packages.pytorch-lightning
- python310Packages.torchinfo
- python39Packages.functorch
- python39Packages.pytorch-lightning
- python39Packages.torchinfo

  82 packages built:

- openai-whisper (python310Packages.openai-whisper)
- python310Packages.arviz
- python310Packages.boxx
- python310Packages.bpycv
- python310Packages.clip
- python310Packages.dalle-mini
- python310Packages.deepwave
- python310Packages.elegy
- python310Packages.ezyrb
- python310Packages.ffcv
- python310Packages.ignite
- python310Packages.monai
- python310Packages.pydmd
- python310Packages.pymc
- python310Packages.pyro-ppl
- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-pfn-extras
- python310Packages.rising
- python310Packages.shap
- python310Packages.skrl
- python310Packages.slicer
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-transformers
- python310Packages.stanza
- python310Packages.tensorboardx
- python310Packages.test-tube
- python310Packages.textacy
- python310Packages.torch (python310Packages.torchWithoutCuda)
- python310Packages.torch-tb-profiler
- python310Packages.torchWithCuda
- python310Packages.torchaudio-bin
- python310Packages.torchgpipe
- python310Packages.torchmetrics
- python310Packages.torchvision
- python310Packages.torchvision-bin
- python310Packages.trainer
- python310Packages.treex
- python310Packages.wandb
- python310Packages.zcs
- python39Packages.arviz
- python39Packages.boxx
- python39Packages.bpycv
- python39Packages.clip
- python39Packages.dalle-mini
- python39Packages.deepwave
- python39Packages.elegy
- python39Packages.ezyrb
- python39Packages.ffcv
- python39Packages.ignite
- python39Packages.monai
- python39Packages.openai-whisper
- python39Packages.pydmd
- python39Packages.pymanopt
- python39Packages.pymc
- python39Packages.pyro-ppl
- python39Packages.pytorch-metric-learning
- python39Packages.pytorch-pfn-extras
- python39Packages.rising
- python39Packages.shap
- python39Packages.skrl
- python39Packages.slicer
- python39Packages.spacy
- python39Packages.spacy-loggers
- python39Packages.spacy-transformers
- python39Packages.stanza
- python39Packages.tensorboardx
- python39Packages.test-tube
- python39Packages.textacy
- python39Packages.torch (python39Packages.torchWithoutCuda)
- python39Packages.torch-tb-profiler
- python39Packages.torchWithCuda
- python39Packages.torchaudio-bin
- python39Packages.torchgpipe
- python39Packages.torchmetrics
- python39Packages.torchvision
- python39Packages.torchvision-bin
- python39Packages.trainer
- python39Packages.treex
- python39Packages.wandb
- python39Packages.zcs
- tts
