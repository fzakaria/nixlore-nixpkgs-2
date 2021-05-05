From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: 0.9.2 -> 0.9.3
Date: Wed, 05 May 2021 14:07:29 +0000
Message-ID: <121800.c832717391@nixpkgs.nixlore.dev>
In-Reply-To: <121800@nixpkgs.nixlore.dev>
References: <121800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121800#issuecomment-832717391
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121800` at 69e7e438 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.kmapper <https://gist.github.com/dadd65320195ae31a4bfbfeafb96a9cc>
- python38Packages.scikit-tda <https://gist.github.com/3cbc177a0f3e0bc2f2a86586a67647f5>
- python39Packages.kmapper <https://gist.github.com/f59eac1e672db9837c7f844a64beb117>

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

Result of `nixpkgs-review pr 121800` at 69e7e438 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python38Packages.cozy <https://gist.github.com/2a4630b5d1460355906d8189c17a569a>
- python38Packages.kmapper <https://gist.github.com/e5b1410bdbb9ec76a75e83c1d9ed1740>
- python38Packages.python-igraph <https://gist.github.com/91e19d0688917e8ce5e95707a70b0fa4>
- python38Packages.scikit-tda <https://gist.github.com/e74e8d323b4066231e3b3fdef12dad1d>
- python39Packages.cozy <https://gist.github.com/3d9f26e30caafcb5b0a987f925c4b6b5>
- python39Packages.kmapper <https://gist.github.com/6c7ebc4e2b2d953e75a42e82d241dce2>
- python39Packages.python-igraph <https://gist.github.com/3d4347de45d1d9d1c33bd356311d7137>

  2 packages built successfully:

- hal-hardware-analyzer
- igraph

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
