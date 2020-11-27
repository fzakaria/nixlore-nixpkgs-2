From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 27 Nov 2020 13:37:43 +0000
Message-ID: <97101.c734839087@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-734839087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 97101` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- couchdb
- couchdb2
- cuter
- elixir_1_6
- erlangR18
- erlangR19
- erlang_basho_R16B02
- gnuradio
- gnuradio-with-packages
- gr-ais
- gr-nacl
- gr-osmosdr
- gr-rds
- grass
- kicad-small
- kicad-unstable-small
- lfe_1_2
- python27Packages.runsnakerun
- python27Packages.squaremap
- python37Packages.kicad
- python38Packages.kicad
- riak-cs
- stanchion
- tsung

  2 packages failed to build:

- mavproxy
- plover.stable

  27 packages built:

- asls
- diff-pdf
- elixir
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- erlang (erlangR22)
- erlangR20
- erlangR21
- erlangR23
- erlang_javac
- erlang_odbc
- erlang_odbc_javac
- lfe (lfe_1_3)
- mercury
- python27Packages.wxPython (python27Packages.wxPython30)
- python27Packages.wxPython_4_0
- python37Packages.wxPython_4_0
- python38Packages.wxPython_4_0
- rabbitmq-server
- rebar
- rebar3
- relxExe
- torchat
- winpdb
- wxmac

Failures are kinda related to this PR because otherwise the python package won't build.
