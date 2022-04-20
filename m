From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: fix gcc11 build due to abseil-cpp version mismatch
Date: Wed, 20 Apr 2022 18:44:24 +0000
Message-ID: <169463.c1104331224@nixpkgs.nixlore.dev>
In-Reply-To: <169463@nixpkgs.nixlore.dev>
References: <169463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169463#issuecomment-1104331224
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169463` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.dm-sonnet
- python310Packages.graph_nets
- python39Packages.dm-sonnet
- python39Packages.graph_nets

  6 packages failed to build:

- python310Packages.dm-haiku
- python310Packages.tensorflow-probability
- python39Packages.elegy
- python39Packages.flax
- python39Packages.tensorflow-probability
- python39Packages.treex

  7 packages built:

- python310Packages.chex
- python310Packages.dm-tree
- python39Packages.chex
- python39Packages.dm-haiku
- python39Packages.dm-tree
- python39Packages.optax
- python39Packages.tensorflow-datasets
