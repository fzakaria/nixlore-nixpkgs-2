From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Sun, 11 Oct 2020 12:14:24 +0000
Message-ID: <99648.c706695945@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-706695945
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > like maybe it was for shell extensions
> 
> Yeah, IIRC that was the reasoning, but Software no longer provides shell extensions, so it's fairly useless without flatpak at the moment.
> 
> Perhaps a `services.flatpak.guiPackages` option makes sense, that way the gnome desktop could add `gnome-software` and other desktops could add their preferred options without any clashes. And people would get a flatpak gui automatically if they enabled flatpak.

Sounds slick, that would mean Plasma Discover users could benefit from, and pantheon with appcenter and... I think that makes the point pretty clear :grin:
