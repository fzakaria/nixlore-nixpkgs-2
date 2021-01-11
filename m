From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Mon, 11 Jan 2021 21:57:14 +0000
Message-ID: <97101.c758250575@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-758250575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 97101` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

20 packages marked as broken and skipped:

- couchdb
- couchdb2
- couchdb3
- cuter
- erlangR18
- erlangR19
- erlang_basho_R16B02
- gnuradio3_7
- gnuradio3_7-unwrapped
- gr-ais
- gr-nacl
- gr-osmosdr
- gr-rds
- grass
- kicad-small
- kicad-unstable-small
- lfe_1_2
- python37Packages.kicad
- python38Packages.kicad
- python39Packages.kicad

  32 packages failed to build and are new build failures:

- asls: log was empty
- diff-pdf: log https://termbin.com/33ah <https://termbin.com/33ah>
- elixir: log was empty
- (elixir_1_11): log was empty
- elixir_1_10: log was empty
- elixir_1_7: log was empty
- elixir_1_8: log was empty
- elixir_1_9: log was empty
- erlang: log was empty
- (erlangR22): log was empty
- erlangR20: log https://termbin.com/6iu8 <https://termbin.com/6iu8>
- erlangR21: log was empty
- erlangR23: log was empty
- erlang_javac: log was empty
- erlang_odbc: log was empty
- erlang_odbc_javac: log was empty
- lfe: log was empty
- (lfe_1_3): log was empty
- mavproxy: log was empty
- mercury: log was empty
- plover.stable: log was empty
- python37Packages.wxPython_4_0: log was empty
- python38Packages.wxPython_4_0: log was empty
- python39Packages.wxPython_4_0: log was empty
- rabbitmq-server: log was empty
- rebar: log was empty
- rebar3: log was empty
- rehex: log was empty
- relxExe: log was empty
- torchat: log was empty
- tsung: log was empty
- winpdb: log was empty

1 package built:

- wxmac
