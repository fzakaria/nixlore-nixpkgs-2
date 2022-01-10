From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] go, buildGoModule, buildGoPackage: default to 1.17
Date: Mon, 10 Jan 2022 23:18:19 +0000
Message-ID: <154059.r848454579@nixpkgs.nixlore.dev>
In-Reply-To: <154059@nixpkgs.nixlore.dev>
References: <154059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154059#pullrequestreview-848454579
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310 failures you can disregard. That package set was just turned on

```
https://github.com/NixOS/nixpkgs/pull/154059

17 packages marked as broken and skipped:
libsForQt512.bismuth libsForQt514.bismuth packetbeat packetbeat6 prometheus-openvpn-exporter python310Packages.dm-sonnet python310Packages.graph_nets python310Packages.optuna python310Packages.rl-coach python310Packages.tensorflow-probability python39Packages.arviz python39Packages.dm-sonnet python39Packages.graph_nets python39Packages.optuna python39Packages.pymc3 python39Packages.rl-coach python39Packages.tensorflow-probability

33 packages failed to build:
aerc aws-lambda-rie gocode-gomod goofys ipfs-cluster mycorrhiza python310Packages.asyncio-nats-client python310Packages.baselines python310Packages.dm-haiku python310Packages.edward python310Packages.einops python310Packages.elegy python310Packages.flax python310Packages.ipfshttpclient python310Packages.jupyter-repo2docker python310Packages.mask-rcnn python310Packages.optax python310Packages.tensorflow python310Packages.tensorflowWithCuda python310Packages.tflearn python310Packages.treex python39Packages.scikit-tda python39Packages.umap-learn sourcehut.metasrht spruce textql tts utahfs victoriametrics vimPlugins.vim-go vouch-proxy wprecon yajsv

1237 packages built:
```
