From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 23.3.4 -> 23.3.4.1
Date: Sat, 22 May 2021 15:57:53 +0000
Message-ID: <124032.c846427767@nixpkgs.nixlore.dev>
In-Reply-To: <124032@nixpkgs.nixlore.dev>
References: <124032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124032#issuecomment-846427767
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124032` at bbc3eab3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixos-install-tools

  7 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- mercury
- notmuch-bower
- rabbitmq-server

  16 packages built successfully:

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
- rebar
- rebar3
- relxExe
- tsung
- wings

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124032` at bbc3eab3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- cl
- wings

  7 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower

  14 packages built successfully:

- ejabberd
- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- elixir_ls
- erlang (erlangR23)
- erlang_nox
- rabbitmq-server
- rebar
- rebar3
- relxExe
- tsung
