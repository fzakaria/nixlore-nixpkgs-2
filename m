From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.8.1 -> 1.9.0
Date: Thu, 17 Jun 2021 11:26:56 +0000
Message-ID: <127094.c863159304@nixpkgs.nixlore.dev>
In-Reply-To: <127094@nixpkgs.nixlore.dev>
References: <127094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127094#issuecomment-863159304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 127094` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- python38Packages.pywick
- python38Packages.shap
- python38Packages.skorch
- python39Packages.pywick
- python39Packages.skorch

  5 packages failed to build and already failed to build on hydra master:

- python39Packages.pytorch-metric-learning: log was empty
- python39Packages.tensorboardx: log was empty
- python39Packages.test-tube: log was empty
- python39Packages.torchvision: log was empty
- tts: log was empty

  7 packages failed to build and are new build failures:

- python38Packages.ignite: log was empty
- python38Packages.pytorch-metric-learning: log was empty
- python38Packages.pytorchWithCuda: log was empty
- python38Packages.rising: log was empty
- python39Packages.ignite: log was empty
- python39Packages.pytorchWithCuda: log was empty
- python39Packages.torchgpipe: log was empty

14 packages built:

- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.slicer
- python38Packages.spacy-transformers
- python38Packages.tensorboardx
- python38Packages.test-tube
- python38Packages.torchgpipe
- python38Packages.torchvision
- python39Packages.pyro-ppl
- python39Packages.pytorch (python39Packages.pytorchWithoutCuda)
- python39Packages.pytorch-lightning
- python39Packages.rising
- python39Packages.slicer

---

build failures are because my connection is not stable enough to download the big files.
