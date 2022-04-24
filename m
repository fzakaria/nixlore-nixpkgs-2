From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Sun, 24 Apr 2022 02:32:55 +0000
Message-ID: <169600.rc857056290@nixpkgs.nixlore.dev>
In-Reply-To: <169600.patch.69b03815604f@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.patch.69b03815604f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r857056290
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -590,6 +591,7 @@ mapAliases ({
>    k3d = throw "k3d has been removed because it was broken and has seen no release since 2016"; # Added 2022-01-04
>    k9copy = throw "k9copy has been removed from nixpkgs, as there is no upstream activity"; # Added 2020-11-06
>    kafkacat = kcat; # Added 2021-10-07
> +  kalendar = libsForQt5.kdeGear.kalendar; # Added 2022-04-21

There is a section below for plasma5Packages. I think it should be placed there instead. 

https://github.com/NixOS/nixpkgs/blob/0b68633bde03e260fb08a118cad295ea33118dfb/pkgs/top-level/aliases.nix#L1496-L1499
