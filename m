From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: xdg-desktop-portal-gtk variant that doesn't pull in GSD/networkmanager/etc
Date: Wed, 01 Jan 2025 14:09:32 +0000
Message-ID: <229702.c2567024657@nixpkgs.nixlore.dev>
In-Reply-To: <229702@nixpkgs.nixlore.dev>
References: <229702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229702#issuecomment-2567024657
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering the other day when rebuilding why my pure KDE setup was pulling in all of `gnome-desktop`, apparently it is because of `xdg-desktop-portal-gtk`. It seems like a pretty massive addition to the system closure size for very little reason...

I don't mind NetworkManager since Plasma uses it for the WiFi widget (very nice to have on a laptop) but I wouldn't want that to pull in the entirety of `gnome-desktop` either.
