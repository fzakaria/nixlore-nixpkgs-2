From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: don't enable LTO on darwin
Date: Fri, 07 May 2021 18:53:00 +0000
Message-ID: <122058.c834691621@nixpkgs.nixlore.dev>
In-Reply-To: <122058@nixpkgs.nixlore.dev>
References: <122058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122058#issuecomment-834691621
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122058` at 48c084a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.kmapper <https://gist.github.com/9a76497bdbb8868bfebe85364dc37f2c>
- python39Packages.kmapper <https://gist.github.com/7a0b69e516faa1574483698c4a9fe7d9>

  1 package skipped due to time constraints:

- python38Packages.scikit-tda

  6 packages built successfully:

- hal-hardware-analyzer
- igraph
- python38Packages.cozy
- python38Packages.python-igraph
- python39Packages.cozy
- python39Packages.python-igraph

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 122058` at cbe9ec66 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.kmapper <https://gist.github.com/1a5b62d76598ac483dc974097d42da0d>
- python39Packages.kmapper <https://gist.github.com/667baec2ef767009a34e4f2328ab235a>

  1 package skipped due to time constraints:

- python38Packages.scikit-tda

  6 packages built successfully:

- hal-hardware-analyzer
- igraph
- python38Packages.cozy
- python38Packages.python-igraph
- python39Packages.cozy
- python39Packages.python-igraph

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
