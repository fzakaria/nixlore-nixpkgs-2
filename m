From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cvxopt: 1.2.6 -> 1.2.7
Date: Wed, 22 Sep 2021 05:54:32 +0000
Message-ID: <138881.c924608731@nixpkgs.nixlore.dev>
In-Reply-To: <138881@nixpkgs.nixlore.dev>
References: <138881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138881#issuecomment-924608731
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138881` at 776745cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scikit-survival <https://gist.github.com/ca6a4b9715ca325505857c5d5f071cf0>
- python39Packages.scikit-survival <https://gist.github.com/563d7061392d619e97ad3008fbed1cdd>

  8 packages built successfully:

- python38Packages.cvxopt
- python38Packages.cvxpy
- python38Packages.osqp
- python38Packages.picos
- python39Packages.cvxopt
- python39Packages.cvxpy
- python39Packages.osqp
- python39Packages.picos

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
