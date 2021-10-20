From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 11:54:59 +0000
Message-ID: <141866.c947591882@nixpkgs.nixlore.dev>
In-Reply-To: <141866@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#issuecomment-947591882
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Thanks!
> > > > Does `./result/bin/qtile start -b wayland` work for you? I'm getting a segfault, not sure what's going on
> > > 
> > > 
> > > It does work for me, yeah. Both nested in a sway session and from a tty.
> > 
> > 
> > Okay good. I also tested with my own derivations and it works when I inherit the dependencies from nixpkgs stable channel, but gives a segfault on current master. Maybe something is wonky in my environment.
> 
> Ah, your GL versions need to match. Otherwise you will get a segfault.

Makes sense, thanks! Sorry for intervening :sweat_smile:
