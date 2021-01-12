From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Tue, 12 Jan 2021 22:33:25 +0000
Message-ID: <97101.c759079932@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-759079932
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

  2 packages failed to build and are new build failures:

- diff-pdf: log https://termbin.com/2bfl <https://termbin.com/2bfl>
- plover.stable: log https://termbin.com/dy80 <https://termbin.com/dy80>

28 packages built:

- asls
- elixir (elixir_1_11)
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
- mavproxy
- mercury
- python37Packages.wxPython_4_0
- python38Packages.wxPython_4_0
- python39Packages.wxPython_4_0
- rabbitmq-server
- rebar
- rebar3
- rehex
- relxExe
- torchat
- tsung
- winpdb
- wxmac

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

winpdb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
