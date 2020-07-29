From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Wed, 29 Jul 2020 05:40:24 +0000
Message-ID: <94073.c665443552@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-665443552
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may happen if your terminals aren't/weren't built from nixpkgs with the new fontconfig...
> 
> Meanwhile, confirming that the cause of the issue would be good (see if it is indeed using apps from nixpkgs before the bump).
> 
> Something like the following should do the trick:
> `nix-store -qR $(readlink -f $(which alacritty))|grep fontconfig`

I second this. That was my first thought, actually. (and what is nightly in this situation, do we mean nixos-unstable?)
The metadata section of this issue template being filled out would be very helpful @heapslip .
