From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] slurm: 20.02.6.1 -> 20.02.7.1
Date: Fri, 28 May 2021 09:41:35 +0000
Message-ID: <124738.c850292896@nixpkgs.nixlore.dev>
In-Reply-To: <124738@nixpkgs.nixlore.dev>
References: <124738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124738#issuecomment-850292896
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124738` at 58b00014 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python27Packages.pyslurm <https://gist.github.com/2632932e1372cc10bed3cfe7047ac0ee>
- python37Packages.pyslurm <https://gist.github.com/f80c524e6cfa70cc1d0880571f290c78>
- python38Packages.pyslurm <https://gist.github.com/df7c79db1df6554f79a6efda844015d8>

  2 packages built successfully:

- slurm
- slurm-spank-x11

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124738` at 58b00014 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python27Packages.pyslurm <https://gist.github.com/91900d255513843a3f2caa7d08daa79a>
- python37Packages.pyslurm <https://gist.github.com/b16d87c43e773785fee19aa90bde82f0>
- python38Packages.pyslurm <https://gist.github.com/c324d82ea312d89e741ec784737b39b9>

  2 packages built successfully:

- slurm
- slurm-spank-x11

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
