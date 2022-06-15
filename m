From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: unbreak on Darwin
Date: Wed, 15 Jun 2022 23:41:23 +0000
Message-ID: <177812.c1157077742@nixpkgs.nixlore.dev>
In-Reply-To: <177812@nixpkgs.nixlore.dev>
References: <177812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177812#issuecomment-1157077742
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 177812` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- ocamlPackages.torch
- python310Packages.pymc
- python310Packages.pymc3
- python310Packages.pytorch-metric-learning
- python310Packages.pywick
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.shap
- python310Packages.skorch
- python39Packages.dalle-mini
- python39Packages.elegy
- python39Packages.pymc
- python39Packages.pymc3
- python39Packages.pytorch-metric-learning
- python39Packages.pywick
- python39Packages.qiskit
- python39Packages.qiskit-machine-learning
- python39Packages.shap
- python39Packages.skorch

  10 packages failed to build:

- python310Packages.arviz
- python310Packages.ffcv
- python310Packages.pytorch-pfn-extras
- python310Packages.spacy-transformers
- python310Packages.tensorboardx
- python39Packages.arviz
- python39Packages.ffcv
- python39Packages.pytorch-pfn-extras
- python39Packages.spacy-transformers
- python39Packages.tensorboardx

  38 packages built:

- openai (python39Packages.openai)
- python310Packages.functorch
- python310Packages.ignite
- python310Packages.openai
- python310Packages.pyro-ppl
- python310Packages.pytorch (python310Packages.pytorchWithoutCuda)
- python310Packages.pytorch-lightning
- python310Packages.rising
- python310Packages.slicer
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.stanza
- python310Packages.test-tube
- python310Packages.textacy
- python310Packages.torch-tb-profiler
- python310Packages.torchgpipe
- python310Packages.torchinfo
- python310Packages.torchmetrics
- python310Packages.torchvision
- python310Packages.wandb
- python39Packages.functorch
- python39Packages.ignite
- python39Packages.pyro-ppl
- python39Packages.pytorch (python39Packages.pytorchWithoutCuda)
- python39Packages.pytorch-lightning
- python39Packages.rising
- python39Packages.slicer
- python39Packages.spacy
- python39Packages.spacy-loggers
- python39Packages.stanza
- python39Packages.test-tube
- python39Packages.textacy
- python39Packages.torch-tb-profiler
- python39Packages.torchgpipe
- python39Packages.torchinfo
- python39Packages.torchmetrics
- python39Packages.torchvision
- python39Packages.wandb
