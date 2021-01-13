From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Wed, 13 Jan 2021 02:58:53 +0000
Message-ID: <105002.c759171575@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-759171575
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the previous issue means that elixir compilation will be broken with rebar3 3.14 which is currently the default version.
I'm wondering if it would be possible to revert to rebar3 3.13.2 which was released in April 2020.
[rebar3 releases](https://github.com/erlang/rebar3/releases)

This seems to be that all the elixir versions before 1.12 would be broken with rebar3 3.14.
Not sure yet how to proceed with this one. Perhaps we would need to keep 2 different versions of rebar3 for compatibility purposes. The other option would be not to care if everybody would use the latest version of elixir anyway. Then perhaps we could revert rebar3 until elixir 1.12 comes out.
