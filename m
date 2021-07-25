From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: 23.3.4.4 -> 23.3.4.5
Date: Sun, 25 Jul 2021 19:02:11 +0000
Message-ID: <131473.c886243941@nixpkgs.nixlore.dev>
In-Reply-To: <131473@nixpkgs.nixlore.dev>
References: <131473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131473#issuecomment-886243941
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131473` at 3f592cf8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower

  17 packages built successfully:

- cl
- ejabberd
- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- elixir_ls
- erlang (erlangR23)
- erlang_nox
- mix2nix
- rabbitmq-server
- rebar
- rebar3
- relxExe
- tsung
- wings

--------

Result of `nixpkgs-review pr 131473` at 3f592cf8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cl <https://gist.github.com/fac1c4709f9a2c1707802ee4436d05e4>
- wings <https://gist.github.com/547a5772a673fac24f7d34bfef03456c>

  6 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- mercury
- notmuch-bower

  15 packages built successfully:

- ejabberd
- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- elixir_ls
- erlang (erlangR23)
- erlang_nox
- nixos-install-tools
- rabbitmq-server
- rebar
- rebar3
- relxExe
- tsung

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
