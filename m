From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.5 -> 1.5.7; containerd_1_4: 1.4.9 -> 1.4.11
Date: Mon, 04 Oct 2021 16:47:34 +0000
Message-ID: <140501.c933665763@nixpkgs.nixlore.dev>
In-Reply-To: <140501@nixpkgs.nixlore.dev>
References: <140501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140501#issuecomment-933665763
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140501` at ccdde0a8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.jupyter-repo2docker <https://gist.github.com/a8ddc815517f479f149b7c59cfb7d388>
- python39Packages.jupyter-repo2docker <https://gist.github.com/802796301e6ca1e7c033a02cd0ef5c95>

  11 packages built successfully:

- charliecloud
- containerd
- containerd_1_4
- docker (docker-edge ,docker_20_10)
- docker-gc
- fn-cli
- grype
- ignite
- nvidia-docker
- out-of-tree
- pipework

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 140501` at ccdde0a8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.jupyter-repo2docker <https://gist.github.com/82471022c12fbf603ba3961fe18a5a21>
- python39Packages.jupyter-repo2docker <https://gist.github.com/98c7390332c6657d20d7ed4bd3afbf48>

  10 packages built successfully:

- charliecloud
- containerd
- containerd_1_4
- docker (docker-edge ,docker_20_10)
- docker-gc
- fn-cli
- grype
- ignite
- out-of-tree
- pipework

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
