From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove "stray" reference from its BEAM artifacts
Date: Wed, 14 Sep 2022 19:01:56 +0000
Message-ID: <191200.c1247183961@nixpkgs.nixlore.dev>
In-Reply-To: <191200@nixpkgs.nixlore.dev>
References: <191200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191200#issuecomment-1247183961
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean in elixir they should already be stripped.

If I remember correctly, it was something like only Erlang dependencies in Mix that didn't get stripped (or rebar3-built deps or something)

> Though I will do some experiments later with an override and see if explicit stripping actually changes the situation.

That would be lovely, thank you! I can also do some experiments in a few hours when I'm able to be back to my NixOS laptop
