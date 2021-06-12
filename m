From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sat, 12 Jun 2021 23:55:30 +0000
Message-ID: <126703.c860127617@nixpkgs.nixlore.dev>
In-Reply-To: <126703@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#issuecomment-860127617
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126703` at f937e0e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- dune-release <https://gist.github.com/6a554306d118a1a47baa2038c3e9ea86>
- framac <https://gist.github.com/b655c90bc460f2e9c3cd58291a169d4a>
- opa <https://gist.github.com/f513b10590ed9d3deda6ff4ceddc1e50>
- opam-installer <https://gist.github.com/8cee99174e61dd9ed42b3a044e611f63>

  5 packages built successfully:

- coqPackages.dpdgraph
- libbap
- python38Packages.bap
- python39Packages.bap
- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126703` at f937e0e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- dune-release <https://gist.github.com/8ce49e18e9aa780f129138039db00325>
- framac <https://gist.github.com/712c6d5d22619a9cf0b3c78cb948dda1>
- opam-installer <https://gist.github.com/1db4b9e509e1a94bdf6c975a96350135>

  6 packages built successfully:

- coqPackages.dpdgraph
- libbap
- opa
- python38Packages.bap
- python39Packages.bap
- why3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
