From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.asttokens: unbreak
Date: Thu, 25 Mar 2021 20:42:21 +0000
Message-ID: <117609.c807449577@nixpkgs.nixlore.dev>
In-Reply-To: <117609@nixpkgs.nixlore.dev>
References: <117609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117609#issuecomment-807449577
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117609` at b618d8da run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python39Packages.executing <https://gist.github.com/d82cdfadfc917445562620bb993dab30>
- python39Packages.icecream <https://gist.github.com/8d42a11a323db168139b5594e998435c>
- python39Packages.stack-data <https://gist.github.com/2afbba25d63aa4e424135de2d9384456>

  3 packages skipped due to time constraints:

- vyper (python38Packages.vyper)
- python39Packages.vyper
- thonny

  5 packages built successfully:

- python38Packages.asttokens
- python38Packages.executing
- python38Packages.icecream
- python38Packages.stack-data
- python39Packages.asttokens

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
