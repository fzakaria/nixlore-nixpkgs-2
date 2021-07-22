From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 22 Jul 2021 01:06:01 +0000
Message-ID: <130297.c884593973@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-884593973
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if we want to factor this out to have it reusable for other erlang applications.

@Ma27 Yes. But that's better tracked by issue #130244 with its task:

> * [ ] Change all Elixir services to listen to `localhost` by default, like [other NixOS services](https://github.com/NixOS/nixpkgs/issues/100192#issuecomment-706633913), adding options to set the listen interface.

and it would make sense for somebody who understands one of the other Elixir services to do it (probably not me for the time being, as Plausible is the first Elixir / Erlang service I use on NixOS).
