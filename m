From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix ghcjs 8.6
Date: Mon, 24 Aug 2020 17:30:38 +0000
Message-ID: <96141.rc475780450@nixpkgs.nixlore.dev>
In-Reply-To: <96141.rc475350122@nixpkgs.nixlore.dev>
References: <96141@nixpkgs.nixlore.dev> <96141.rc475350122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141#discussion_r475780450
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -94,4 +94,12 @@ self: super: {
> [...]
> +
> +  # ghcjs 8.6.x relies on shelly < 1.9.0 (default is 1.9.0 in current package set, adding 1.8.1).
> +  shelly_1_8_1 = super.callCabal2nix "shelly" (pkgs.fetchFromGitHub {
> +    owner = "gregwebs";
> +    repo = "Shelly.hs";
> +    rev = "d0a185c7dee96820fc3652e7603d81a28276d76c";
> +    sha256 = "173msjlq6yxpvd3900ajmd8znyg9kfg5csbxbiz4m7hvxkg8kbkn";
> +  }) {};

Thanks, @cdepillabout . Will do.
