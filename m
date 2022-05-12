From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNUcash: 4.9 -> 4.10
Date: Thu, 12 May 2022 00:28:09 +0000
Message-ID: <172445.rc870849817@nixpkgs.nixlore.dev>
In-Reply-To: <172445.patch.b9c570e59d18@nixpkgs.nixlore.dev>
References: <172445@nixpkgs.nixlore.dev> <172445.patch.b9c570e59d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172445#discussion_r870849817
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -26,12 +26,12 @@
> [...]
> -  version = "4.9";
> +  version = "4.10";
>  
>    # raw source code doesn't work out of box; fetchFromGitHub not usable
>    src = fetchurl {
>      url = "https://github.com/Gnucash/gnucash/releases/download/${version}/${pname}-${version}.tar.bz2";
> -    hash = "sha256-mlUcMMG3EhmfwiJ6EJr7mE177xjhOBcLvHIlxsH6ty0=";
> +    hash = "sha256:0fy9p5fgi2i0x7acg5fnkfdrxxd3dypi3ykvnj53hfbfky8vpm3z";

Convert using `nix hash to-sri <sha256:hash>`
```suggestion
    hash = "sha256-f9S7kZ9uOTiKtHv6Ea9vo/Wem5vWlcfU6SCK+Fy5yTs=";
```
