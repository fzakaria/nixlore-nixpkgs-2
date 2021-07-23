From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.3 -> 24.0.4
Date: Fri, 23 Jul 2021 16:03:20 +0000
Message-ID: <131175.c885740539@nixpkgs.nixlore.dev>
In-Reply-To: <131175@nixpkgs.nixlore.dev>
References: <131175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131175#issuecomment-885740539
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131175` at ab5753d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cl <https://gist.github.com/2c0bdb5e5a630c3d4997fc98f47e64f1>
- wings <https://gist.github.com/b96f683a3ff9dc67ffbba26c873a74cd>

  8 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_nox
- erlang_odbc
- erlang_odbc_javac
- mercury
- notmuch-bower
- pleroma

  15 packages built successfully:

- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- elixir_ls
- elvis-erlang
- erlang (erlangR24)
- erlfmt
- nixos-install-tools
- plausible
- rebar
- rebar3
- tsung

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131175` at ab5753d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_nox
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower

  19 packages built successfully:

- cl
- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- elixir_ls
- elvis-erlang
- erlang (erlangR24)
- erlang_odbc
- erlfmt
- mix2nix
- plausible
- pleroma
- rebar
- rebar3
- tsung
- wings
