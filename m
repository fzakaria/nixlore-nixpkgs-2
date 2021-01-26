From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ser2net, gensio: bump to 4.3.2 and 2.2.3
Date: Tue, 26 Jan 2021 14:21:38 +0000
Message-ID: <110855.rc564546475@nixpkgs.nixlore.dev>
In-Reply-To: <110855.patch.0e56f996813d@nixpkgs.nixlore.dev>
References: <110855@nixpkgs.nixlore.dev> <110855.patch.0e56f996813d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110855#discussion_r564546475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
> @@ -9,23 +9,15 @@
> [...]
>      owner = "cminyard";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "083khzvyvcgi9j99hbaswglivm9s6dly6spjvisvyacavaybgwgb";
> +    sha256 = "sha256-jWKm64RvVkeA/Zvy8VIAXMykuqv2FEzsduN2zcPm4ME=";
>    };
>  
> -  patches =  [

Please remove fetchpatch from inputs.
