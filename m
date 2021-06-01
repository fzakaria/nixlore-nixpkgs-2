From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.1 -> 24.0.2
Date: Tue, 01 Jun 2021 10:46:28 +0000
Message-ID: <125186.c852024437@nixpkgs.nixlore.dev>
In-Reply-To: <125186@nixpkgs.nixlore.dev>
References: <125186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125186#issuecomment-852024437
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125186` at 7ca172e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cl <https://gist.github.com/45eab233e94d5bb52062f03b539ce71c>
- wings <https://gist.github.com/cc237a0fe38d2c9dc971b8492230deef>

  7 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_nox
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower

  12 packages built successfully:

- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- elixir_ls
- erlang (erlangR24)
- erlang_odbc
- rebar
- rebar3
- tsung

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125186` at 7ca172e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_nox
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower

  15 packages built successfully:

- cl
- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- elixir_ls
- erlang (erlangR24)
- erlang_odbc
- mix2nix
- rebar
- rebar3
- tsung
- wings
