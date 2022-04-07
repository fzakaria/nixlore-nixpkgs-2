From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-wallpapers: init at 1.0
Date: Thu, 07 Apr 2022 20:46:15 +0000
Message-ID: <166269.c1092185589@nixpkgs.nixlore.dev>
In-Reply-To: <166269@nixpkgs.nixlore.dev>
References: <166269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166269#issuecomment-1092185589
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think wallpapers belong as packages inside nixpkgs. Wallpapers increase the closure size of the channels. If you want to manage your wallpapers with nix you should use fetchurl directly from your config or add it as a package to your own personal config since wallpaper don't benefit from the binary cache provided for nixpkgs.
> 
> This package will be over 115MB of just `.png` and `.jpg` files...

On the one hand, I tend to agree: The closure size of the full channel is already huge.

On the other hand, we already have other wallpaper collections (adapta-backgrounds, fedora-backgrounds), the increase in closure size is small compared to the total closure size of the full channel, and most importantly: We have an issue with discoverability, right? If @sei40kr keeps this code to themselves, or pushes it somewhere on GitHub, others are likely to reproduce their efforts.
