From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.3.8 -> 2.4.0
Date: Mon, 18 Jan 2021 11:14:27 +0000
Message-ID: <106597.rc559491606@nixpkgs.nixlore.dev>
In-Reply-To: <106597.patch.d90b0f22cf32@nixpkgs.nixlore.dev>
References: <106597@nixpkgs.nixlore.dev> <106597.patch.d90b0f22cf32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106597#discussion_r559491606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
> @@ -2,25 +2,19 @@
> [...]
> +    sha256 = "11vda7aqq82kpr88v4hr7zg19zfq970n3z4qp25my8b1fvlgdjhi";
>    };
>  
>    outputs = [ "out" ];
>  
>    patches = [
>      ./wallabag-data.patch # exposes $WALLABAG_DATA
> -    (fetchurl {

Please remove fetchurl from inputs.
