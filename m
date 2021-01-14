From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavpack: 5.3.0 -> 5.4.0
Date: Thu, 14 Jan 2021 01:51:39 +0000
Message-ID: <109323.rc556992932@nixpkgs.nixlore.dev>
In-Reply-To: <109323.rc556933622@nixpkgs.nixlore.dev>
References: <109323@nixpkgs.nixlore.dev> <109323.rc556933622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109323#discussion_r556992932
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wavpack/default.nix b/pkgs/development/libraries/wavpack/default.nix
> @@ -1,21 +1,22 @@
> [...]
>    };
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      description = "Hybrid audio compression format";
> -    homepage    = "http://www.wavpack.com/";
> +    homepage    = "https://www.wavpack.com/";
> +    changelog   = "https://github.com/dbry/WavPack/releases/tag/${version}";

The NEWS file might actually be a better candidate for this, as it seems to include more information.
