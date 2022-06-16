From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: unbreak on Darwin
Date: Thu, 16 Jun 2022 00:06:14 +0000
Message-ID: <177812.c1157087961@nixpkgs.nixlore.dev>
In-Reply-To: <177812@nixpkgs.nixlore.dev>
References: <177812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177812#issuecomment-1157087961
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 177812` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  31 packages failed to build:

- ocamlPackages.torch
- openai (python39Packages.openai)
- python310Packages.ffcv
- python310Packages.ignite
- python310Packages.openai
- python310Packages.pytorch-lightning
- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-pfn-extras
- python310Packages.pywick
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.shap
- python310Packages.skorch
- python310Packages.spacy-loggers
- python310Packages.tensorboardx
- python310Packages.torchmetrics
- python310Packages.wandb
- python39Packages.ffcv
- python39Packages.ignite
- python39Packages.pytorch-lightning
- python39Packages.pytorch-metric-learning
- python39Packages.pytorch-pfn-extras
- python39Packages.pywick
- python39Packages.qiskit
- python39Packages.qiskit-machine-learning
- python39Packages.shap
- python39Packages.skorch
- python39Packages.spacy-loggers
- python39Packages.tensorboardx
- python39Packages.torchmetrics
- python39Packages.wandb

  18 packages built:

- python310Packages.pyro-ppl
- python310Packages.pytorch (python310Packages.pytorchWithoutCuda)
- python310Packages.rising
- python310Packages.slicer
- python310Packages.stanza
- python310Packages.torch-tb-profiler
- python310Packages.torchgpipe
- python310Packages.torchinfo
- python310Packages.torchvision
- python39Packages.pyro-ppl
- python39Packages.pytorch (python39Packages.pytorchWithoutCuda)
- python39Packages.rising
- python39Packages.slicer
- python39Packages.stanza
- python39Packages.torch-tb-profiler
- python39Packages.torchgpipe
- python39Packages.torchinfo
- python39Packages.torchvision

(Note that this was run with `NIXPKGS_ALLOW_BROKEN=1` since `pyopenssl` is marked as broken on `aarch64-darwin`, but it does in fact build and is a dependency of `pytorch`.)
