From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir iex segfaults on Apple m1
Date: Fri, 04 Mar 2022 17:46:06 +0000
Message-ID: <130665.c1059382942@nixpkgs.nixlore.dev>
In-Reply-To: <130665@nixpkgs.nixlore.dev>
References: <130665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130665#issuecomment-1059382942
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd actually be interested in understanding if there's a fix that can be had with running under Rosetta 2 as it's not uncommon for software to have not been ported yet to aarch64 (in my case it's an ODBC Driver that isn't open source).

I also might recommend a title change to this issue to maybe  "x86_64-darwin elixir/erlang segfaults on aarch64-darwin when running under Rosetta 2" as I think it's Erlang itself that's segfaulting and not necessary elixir.
