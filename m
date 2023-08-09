From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Wed, 09 Aug 2023 16:27:22 +0000
Message-ID: <247425.rc1288862582@nixpkgs.nixlore.dev>
In-Reply-To: <247425.rc1287549342@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev> <247425.rc1287549342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#discussion_r1288862582
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/termusic/default.nix b/pkgs/applications/audio/termusic/default.nix
> @@ -1,31 +1,38 @@
> [...]
>  , alsa-lib
>  , darwin
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "termusic";
> -  version = "0.7.10";
> +  version = "v0.7.11";

Thanks for this hint, I actually disliked adding that 'v' there, but didn't see the possibility to expand the variable inside the string.
