From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc beam section: Takle TODO
Date: Sat, 04 Dec 2021 19:03:34 +0000
Message-ID: <148624.c986077306@nixpkgs.nixlore.dev>
In-Reply-To: <148624@nixpkgs.nixlore.dev>
References: <148624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148624#issuecomment-986077306
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Hello Raphael. I found a way to make hex available the "Nix" way.

`export MIX_PATH="${beam.packages.erlang.hex}/lib/erlang/lib/hex/ebin"`

I think installed hex via `mix local.hex` into MIX_HOME will take precedence, but I'm not 100% sure...
