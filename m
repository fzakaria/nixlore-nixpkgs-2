From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: df location
Date: Thu, 15 Oct 2020 11:51:50 +0000
Message-ID: <99387.c709236830@nixpkgs.nixlore.dev>
In-Reply-To: <99387@nixpkgs.nixlore.dev>
References: <99387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99387#issuecomment-709236830
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not intimately familiar with erlang and I'm not a nixpkgs maintainer so I don't know how likely it is;

You have a few options:
1. create an overlay for yourself and build your modified erlang locally. You can do this while you wait for something to happen in nixpkgs and while waiting for erlang to release a stable version eventually
2. it looks like we dont currently ship any patches https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/interpreters/ so I'd try to ask the maintainers and / or someone on Freenode/#nixos-dev about shipping modifications
3. you could try making an "unstable" attribute that points to a recent erlang commit

We generally do option 2 for things that aren't yet, or wont be upstreamed, but of course people are allowed to use their judgment.
Option 1 is probably the fastest thing to get something working for you _right now_.
Option 3 is easier than option 2, if it's viable.
