From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 20.11.7.1 -> 20.11.8.1
Date: Mon, 05 Jul 2021 09:48:04 +0000
Message-ID: <129307.c873972665@nixpkgs.nixlore.dev>
In-Reply-To: <129307@nixpkgs.nixlore.dev>
References: <129307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129307#issuecomment-873972665
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129307` at 8cc1f124 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pyslurm <https://gist.github.com/49f0bcfa1047fa5c191d5f40b3bc0d3e>
- python39Packages.pyslurm <https://gist.github.com/1d12da340c24a0f345c90a0e78f86997>

  2 packages built successfully:

- slurm
- slurm-spank-x11

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129307` at 8cc1f124 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pyslurm <https://gist.github.com/59fe00913d885a171e2b5ea4f340ad9d>
- python39Packages.pyslurm <https://gist.github.com/ada9c2f78c42fa44110b0e45cc9153bb>

  2 packages built successfully:

- slurm
- slurm-spank-x11

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
