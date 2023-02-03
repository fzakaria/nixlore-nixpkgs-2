From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5Packages.plasmaMobileGear: 22.11 -> 23.01.0
Date: Fri, 03 Feb 2023 03:53:12 +0000
Message-ID: <214284.rc1095329822@nixpkgs.nixlore.dev>
In-Reply-To: <214284.rc1095276934@nixpkgs.nixlore.dev>
References: <214284@nixpkgs.nixlore.dev> <214284.rc1095276934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214284#discussion_r1095329822
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/tokodon.nix b/pkgs/applications/plasma-mobile/tokodon.nix
> @@ -34,14 +34,14 @@
>  libsForQt5.mkDerivation rec {
>    pname = "tokodon";
>  
> -  version = "22.11.2";
> +  version = "23.01.0";

> Whose policy?

Nixpkgs, NixOS.

> > Maybe we ignore the problem for now and wait for KDE Gear 23.04, since **anyway** the whole future of the package set needs to be reconsidered?
> 
> I doubt it would be added to KDE Gear if it wasn't even part of Plasma Mobile Gear. 

[It was part of Plasma Mobile Gear 22.11](https://download.kde.org/stable/plasma-mobile/22.11/), and it started being included in 21.06. What was missing was the `.2` upgrade, which fixed major issues.

Though really what I meant wasn't that 23.04 would change the status of Tokodon being part of a Gear package, but that we can delay deciding what happens with Tokodon to when Plasma Mobile Gear is torn down.
