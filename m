From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sun, 06 Jun 2021 00:24:51 +0000
Message-ID: <125867.c855315533@nixpkgs.nixlore.dev>
In-Reply-To: <125867@nixpkgs.nixlore.dev>
References: <125867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125867#issuecomment-855315533
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125867` at 4bb816b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dune-release <https://gist.github.com/5e3a28fd9dfe7f87c646b264875e10ec>
- framac <https://gist.github.com/64c0438578b1862c9fb48b2ea0a0d003>
- opam-installer <https://gist.github.com/981e71e73d220754a3fb031d6f7306f0>

  6 packages built successfully:

- coqPackages.dpdgraph
- libbap
- opa
- python38Packages.bap
- python39Packages.bap
- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125867` at 4bb816b7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- dune-release <https://gist.github.com/ec90a54011d4836f2ec5166fd6f333ea>
- framac <https://gist.github.com/06931910e1f7b2e1e336b74d8ab2a59c>
- opa <https://gist.github.com/6f17becbb7afd5490e6ef8ab734147a8>
- opam-installer <https://gist.github.com/7c30bdad118d21cb7abc37c63719bd89>

  5 packages built successfully:

- coqPackages.dpdgraph
- libbap
- python38Packages.bap
- python39Packages.bap
- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
