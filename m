From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 build failing with erlangR23
Date: Wed, 25 Nov 2020 02:56:05 +0000
Message-ID: <104842.c733430480@nixpkgs.nixlore.dev>
In-Reply-To: <104842@nixpkgs.nixlore.dev>
References: <104842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104842#issuecomment-733430480
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested with rebar 3.14 and this specific error is fixed. I get another error though
```
===> Compiling hackney
===> Compiling src/hackney_util.erl failed
src/hackney_util.erl:20: can't find include file "hackney.hrl"

==> union
** (Mix) Could not compile dependency :hackney, "/nix/store/ynp3rc9vhw4k48nkvhmlv9j7fkiv5bvn-rebar3-3.14.2/bin/rebar3 bare compile --paths /private/tmp/nix-build-union-0.3.8.drv-0/source/_build/prod/lib/*/ebin" command failed. You can recompile this dependency with "mix deps.compile hackney", update it with "mix deps.update hackney" or clean it with "mix deps.clean hackney"
```

If you prefer closing this issue and re-opening another, let me know.
