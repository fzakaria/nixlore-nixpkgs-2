From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.8.1 -> 1.9.0
Date: Wed, 16 Jun 2021 21:59:38 +0000
Message-ID: <127094.c862757580@nixpkgs.nixlore.dev>
In-Reply-To: <127094@nixpkgs.nixlore.dev>
References: <127094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127094#issuecomment-862757580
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

  1 package failed to build and already failed to build on hydra master:

- tts: log was empty

  3 packages failed to build and are new build failures:

- python38Packages.ignite: plain log <https://termbin.com/3x62>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d9c6be95d61a211db3893adb68098014/raw/index.html>
- python38Packages.pytorchWithCuda: log was empty
- python39Packages.pytorchWithCuda: log was empty

22 packages built:

- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.rising
- python38Packages.slicer
- python38Packages.spacy-transformers
- python38Packages.tensorboardx
- python38Packages.test-tube
- python38Packages.torchgpipe
- python38Packages.torchvision
- python39Packages.ignite
- python39Packages.pyro-ppl
- python39Packages.pytorch (python39Packages.pytorchWithoutCuda)
- python39Packages.pytorch-lightning
- python39Packages.pytorch-metric-learning
- python39Packages.rising
- python39Packages.slicer
- python39Packages.tensorboardx
- python39Packages.test-tube
- python39Packages.torchgpipe
- python39Packages.torchvision
