From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5Packages.plasmaMobileGear: 22.11 -> 23.01.0
Date: Fri, 03 Feb 2023 01:58:37 +0000
Message-ID: <214284.rc1095276934@nixpkgs.nixlore.dev>
In-Reply-To: <214284.patch.008469a60095@nixpkgs.nixlore.dev>
References: <214284@nixpkgs.nixlore.dev> <214284.patch.008469a60095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214284#discussion_r1095276934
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

Woops, it seems in the end *maybe* there is something to do. I hadn't noticed this change when writing that earlier frustration.

The releases are now (and were since 22.11.2 it seems) handled outside of gear packages

 - https://download.kde.org/stable/tokodon/

The general policy is to prefer the source tarball releases from upstreams.


Maybe we ignore the problem for now and wait for KDE Gear 23.04, since **anyway** the whole future of the package set needs to be reconsidered?
