From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fix: 20130611 -> 20201120
Date: Sat, 05 Jun 2021 15:54:08 +0000
Message-ID: <125809.c855258828@nixpkgs.nixlore.dev>
In-Reply-To: <125809@nixpkgs.nixlore.dev>
References: <125809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125809#issuecomment-855258828
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125809` at de8915c0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- ocamlformat_0_14_0 <https://gist.github.com/68d5638152ff0607f2393b48ab77a45f>
- ocamlformat_0_14_1 <https://gist.github.com/61d61753a6fe6969674df7abf2243c9f>
- ocamlformat_0_14_2 <https://gist.github.com/74018b3fba701e8dcc787a0e653da8a6>

  7 packages built successfully:

- ocamlformat (ocamlformat_0_18_0)
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0
- reason

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125809` at de8915c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- ocamlformat (ocamlformat_0_18_0)
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- ocamlformat_0_15_0
- ocamlformat_0_15_1
- ocamlformat_0_16_0
- ocamlformat_0_17_0
- reason
