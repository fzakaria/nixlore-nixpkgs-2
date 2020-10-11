From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Sun, 11 Oct 2020 10:49:41 +0000
Message-ID: <99648.c706685735@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-706685735
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GNOME Software is not usable in the live environment and i think also in GNOME unless you activate Flatpak, so maybe don't have it by dafault in GNOME? People will review NixOS and say it's broken...
> 
> ![Screenshot from 2020-10-11 10-25-24](https://user-images.githubusercontent.com/91113/95676575-594fe780-0bbf-11eb-948e-6a937adce97b.png)
> 
> Also, i noticed GNOME uses Wayland now. Does that generally work, for example with games using Steam?

There's Xwayland :+1: We thought to default to the xorg session, but that's old news (it's been default for a bit) and the Wayland session should be fine for the live system. I've played stuff using Steam on the Wayland session just fine, I believe it will just use Xwayland when necessary.
