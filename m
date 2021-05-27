From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: main R23 -> R24
Date: Thu, 27 May 2021 14:52:46 +0000
Message-ID: <124587.c849701628@nixpkgs.nixlore.dev>
In-Reply-To: <124587@nixpkgs.nixlore.dev>
References: <124587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124587#issuecomment-849701628
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124587` at 266f3fe1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- cl <https://gist.github.com/96f7af805172d348503c756bb36c0a7d>
- elixir_1_8 <https://gist.github.com/0eb1cb66912796e823cfb44a81f71445>
- wings <https://gist.github.com/c7dd23d09e0b48a2fd546c6a77c6a610>

  9 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower
- rabbitmq-server
- relxExe

  12 packages built successfully:

- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- elixir_ls
- erlang
- erlang_nox
- rebar
- rebar3
- tsung

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124587` at 266f3fe1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- elixir_1_8 <https://gist.github.com/e0afee57737dd29a8db8283b33fb8f33>
- relxExe <https://gist.github.com/3382a3e1322bfe57a8f660d4148104c8>

  9 packages skipped due to time constraints:

- ejabberd
- erlang-ls
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower
- rabbitmq-server

  14 packages built successfully:

- cl
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- elixir_ls
- erlang
- erlang_nox
- mix2nix
- rebar
- rebar3
- tsung
- wings

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
