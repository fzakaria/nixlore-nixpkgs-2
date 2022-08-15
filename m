From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: 5-0-706-0 -> 5-0-723-0; geogebra6: 6-0-676-0 -> 6-0-723-0
Date: Mon, 15 Aug 2022 19:45:30 +0000
Message-ID: <185526.rc946069898@nixpkgs.nixlore.dev>
In-Reply-To: <185526.patch.8bf518b9fb30@nixpkgs.nixlore.dev>
References: <185526@nixpkgs.nixlore.dev> <185526.patch.8bf518b9fb30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185526#discussion_r946069898
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
> @@ -31,10 +31,10 @@ let
> [...]
>      sourceProvenance = with sourceTypes; [
>        binaryBytecode
> -      binaryNativeCode  # some jars include native binaries
> +      binaryNativeCode # some jars include native binaries
>      ];
>      platforms = with platforms; linux ++ darwin;
> -    hydraPlatforms = [];
> +    hydraPlatforms = [ ];

Please do not change layout in an update commit. As this messes up `git blame` if merged.
