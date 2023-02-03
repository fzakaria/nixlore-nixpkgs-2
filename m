From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5Packages.plasmaMobileGear: 22.11 -> 23.01.0
Date: Fri, 03 Feb 2023 02:10:07 +0000
Message-ID: <214284.rc1095286547@nixpkgs.nixlore.dev>
In-Reply-To: <214284.rc1095276934@nixpkgs.nixlore.dev>
References: <214284@nixpkgs.nixlore.dev> <214284.rc1095276934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214284#discussion_r1095286547
X-GitHub-Login: dotlambda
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

> The general policy is to prefer the source tarball releases from upstreams.

Whose policy?

> Maybe we ignore the problem for now and wait for KDE Gear 23.04, since **anyway** the whole future of the package set needs to be reconsidered?

I doubt it would be added to KDE Gear if it wasn't even part of Plasma Mobile Gear. But I definitely wouldn't move the entire expression yet.
