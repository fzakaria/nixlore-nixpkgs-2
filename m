From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gast: 0.5.0 -> 0.5.1
Date: Mon, 26 Jul 2021 20:31:15 +0000
Message-ID: <131582.c887006271@nixpkgs.nixlore.dev>
In-Reply-To: <131582@nixpkgs.nixlore.dev>
References: <131582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131582#issuecomment-887006271
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131582` at f88cc5a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.tensorflowWithCuda
- python39Packages.tensorflowWithCuda

  29 packages skipped due to time constraints:

- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.scikit-tda
- ...

  6 packages built successfully:

- python38Packages.beniget
- python38Packages.gast
- python38Packages.pythran
- python39Packages.beniget
- python39Packages.gast
- python39Packages.pythran

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/gast/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 131582` at efd3e497 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  33 packages skipped due to time constraints:

- gpt2tc
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- ...

  6 packages built successfully:

- python38Packages.beniget
- python38Packages.gast
- python38Packages.pythran
- python39Packages.beniget
- python39Packages.gast
- python39Packages.pythran
