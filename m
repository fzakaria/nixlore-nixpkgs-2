From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.diskdev_cmds: fix build on m1 by bumping xnu version
Date: Sun, 16 Jan 2022 18:19:38 +0000
Message-ID: <155077.c1013926207@nixpkgs.nixlore.dev>
In-Reply-To: <155077@nixpkgs.nixlore.dev>
References: <155077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155077#issuecomment-1013926207
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155077` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- alpine-make-vm-image
- bitcoin-unlimited
- bitcoind-unlimited
- litecoin
- litecoind
- ocamlPackages.torch
- ori
- pivx
- python310Packages.einops
- python310Packages.elegy
- python310Packages.ignite
- python310Packages.pyro-ppl
- python310Packages.pytorch
- python310Packages.pytorch-lightning
- python310Packages.pytorch-metric-learning
- python310Packages.pytorchWithoutCuda
- python310Packages.pywick
- python310Packages.rising
- python310Packages.skorch
- python310Packages.slicer
- python310Packages.stanza
- python310Packages.tensorboardx
- python310Packages.test-tube
- python310Packages.torchgpipe
- python310Packages.torchinfo
- python310Packages.torchvision
- python310Packages.treex
- python39Packages.einops
- python39Packages.elegy
- python39Packages.ignite
- python39Packages.pyro-ppl
- python39Packages.pytorch
- python39Packages.pytorch-lightning
- python39Packages.pytorch-metric-learning
- python39Packages.pytorchWithoutCuda
- python39Packages.pywick
- python39Packages.qiskit
- python39Packages.qiskit-machine-learning
- python39Packages.rising
- python39Packages.shap
- python39Packages.skorch
- python39Packages.slicer
- python39Packages.stanza
- python39Packages.tensorboardx
- python39Packages.test-tube
- python39Packages.torchgpipe
- python39Packages.torchinfo
- python39Packages.torchvision
- python39Packages.treex
- rpi-imager

  8 packages failed to build:

- dashpay
- eject
- elasticsearch
- halfempty
- logger
- pivxd
- unixtools.wall
- unnethack

  29 packages built:

- atinout
- calc
- elasticsearch-oss
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-lemmagen
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- fishPlugins.fzf-fish
- git-quick-stats
- git-recent
- imag
- mount
- ntfs3g
- openvpn_learnaddress
- python310Packages.git-annex-adapter
- python39Packages.git-annex-adapter
- quota
- rmlint
- solanum
- transcrypt
- umount
- unixtools.fdisk
- unixtools.fsck
- unixtools.util-linux
- vifm
