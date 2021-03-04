From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 23.1.4 -> 23.2.6, 22.3 -> 22.3.4.16, 21.3.8.3 -> 21.3.8.21
Date: Thu, 04 Mar 2021 00:56:24 +0000
Message-ID: <114589.c790198096@nixpkgs.nixlore.dev>
In-Reply-To: <114589@nixpkgs.nixlore.dev>
References: <114589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114589#issuecomment-790198096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114589` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

9 packages marked as broken and skipped:

- couchdb
- couchdb2
- couchdb3
- cuter
- erlangR18
- erlangR19
- erlang_basho_R16B02
- lfe_1_2
- tsung

  1 package failed to build and are new build failure:

- erlangR20: plain log <https://termbin.com/41mk>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/27d898446e67c2de8dd11e72139c1fec/raw/index.html>

19 packages built:

- asls
- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- erlang (erlangR23)
- erlangR21
- erlangR22
- erlang_javac
- erlang_nox
- erlang_odbc
- erlang_odbc_javac
- lfe (lfe_1_3)
- mercury
- rabbitmq-server
- rebar
- rebar3
- relxExe

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

asls:

warning: EvalError
Cannot evaluate attribute ‘asls’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

elixir:

warning: EvalError
Cannot evaluate attribute ‘elixir’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

elixir_1_10:

warning: EvalError
Cannot evaluate attribute ‘elixir_1_10’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

elixir_1_7:

warning: EvalError
Cannot evaluate attribute ‘elixir_1_7’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

elixir_1_8:

warning: EvalError
Cannot evaluate attribute ‘elixir_1_8’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

elixir_1_9:

warning: EvalError
Cannot evaluate attribute ‘elixir_1_9’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlang:

warning: EvalError
Cannot evaluate attribute ‘erlang’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlangR20:

warning: EvalError
Cannot evaluate attribute ‘erlangR20’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlangR21:

warning: EvalError
Cannot evaluate attribute ‘erlangR21’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlangR22:

warning: EvalError
Cannot evaluate attribute ‘erlangR22’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlang_javac:

warning: EvalError
Cannot evaluate attribute ‘erlang_javac’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlang_nox:

warning: EvalError
Cannot evaluate attribute ‘erlang_nox’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlang_odbc:

warning: EvalError
Cannot evaluate attribute ‘erlang_odbc’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

erlang_odbc_javac:

warning: EvalError
Cannot evaluate attribute ‘erlang_odbc_javac’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

lfe:

warning: EvalError
Cannot evaluate attribute ‘lfe’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

mercury:

warning: EvalError
Cannot evaluate attribute ‘mercury’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

rabbitmq-server:

warning: EvalError
Cannot evaluate attribute ‘rabbitmq-server’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

rebar:

warning: EvalError
Cannot evaluate attribute ‘rebar’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

rebar3:

warning: EvalError
Cannot evaluate attribute ‘rebar3’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.

relxExe:

warning: EvalError
Cannot evaluate attribute ‘relxExe’ in ‘/nix/store/ll4jzpnp99mxqiqmbb1yys6lz18h046x-nixpkgs’.
