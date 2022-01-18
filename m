From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: add support for GTK2
Date: Tue, 18 Jan 2022 03:03:57 +0000
Message-ID: <155396.c1015029715@nixpkgs.nixlore.dev>
In-Reply-To: <155396@nixpkgs.nixlore.dev>
References: <155396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155396#issuecomment-1015029715
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Eh, in for penny, in for a pound.
> > How about you just enable gtk2 unconditionally, and keep:
> > ```
> > audacious = libsForQt5.callPackage ../applications/audio/audacious { };
> > audaciousQt5 = audacious;
> > ```
> 
> I think having the option to enable/disable it is nice. Also, I wouldn't introduce this alias per se, however since we already have `audaciousQt5` alias, I think it makes sense it to be a build without GTK support.
> 

Fair enough.

> > If it's explicitly supported by upstream, then I don't really see the problem. My only real concern is which UI it defaults to on first launch, e.g. I'm running Plasma - does it default to Qt5?
> 
> It always defaults to Qt5. You need to explicitly select GTK2 mode into settings for it to work.

Ah, well that's fine then. Sounds good.
