From: "ymtszw" <ymtszw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Erlang R24 to 24.3.4.2
Date: Thu, 21 Jul 2022 12:49:23 +0000
Message-ID: <182118.c1191444154@nixpkgs.nixlore.dev>
In-Reply-To: <182118@nixpkgs.nixlore.dev>
References: <182118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182118#issuecomment-1191444154
X-GitHub-Login: ymtszw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test-built on M1 mac and mostly looking similar to x86_64-linux, with fewer packages.

Result of `nixpkgs-review rev HEAD` on M1 mac:
<pre>
22 packages built:
elixir elixir_1_10 elixir_1_11 elixir_1_12 elixir_1_9 elixir_ls elvis-erlang erlang erlang-ls erlang_javac erlang_nox erlang_odbc erlang_odbc_javac erlfmt mercury mix2nix plausible pleroma rabbitmq-server rebar rebar3 tsung
</pre>
<pre>
1 package marked as broken and skipped:
pleroma-otp
</pre>

`erlang` and `elixir` related binaries in `./results` are manual-tested and basic functionalities are looking fine. Opening up fore review.
