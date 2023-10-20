From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Fri, 20 Oct 2023 20:53:00 +0000
Message-ID: <222118.rc1367475990@nixpkgs.nixlore.dev>
In-Reply-To: <222118.patch.466240f8cbe3@nixpkgs.nixlore.dev>
References: <222118@nixpkgs.nixlore.dev> <222118.patch.466240f8cbe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222118#discussion_r1367475990
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
> @@ -1,37 +1,83 @@
> [...]
> +}:
>  
> -appimageTools.wrapType2 rec {
> +let
>    pname = "osu-lazer-bin";
> -  version = "2023.301.0";
> +  version = "2023.305.0";
> +  name = "${pname}-${version}";

Why was this necessary?
