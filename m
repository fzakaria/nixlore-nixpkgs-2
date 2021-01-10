From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 10:31:43 +0000
Message-ID: <108923.rc554546450@nixpkgs.nixlore.dev>
In-Reply-To: <108923.patch.69d1e62b36bf@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.patch.69d1e62b36bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554546450
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -103,27 +109,21 @@ let
> [...]
>        rev = "v${version}";
> -      sha256 = "sha256-ncwIkqLDqrB33pB9/FTlBklsIJUEvnDUmyAeUfufCFs=";
> +      sha256 = "0yl06aypfxrcs35828xf04mkidz1x0j89v0q5h4d2xps1cb5rv3f";
>      };
>  
>      patches = [
> -      # Fixes for NixOS jsoncpp
> -      ./system-jsoncpp.patch

Does it still uses the system jsoncpp? If not please remove it from buildInputs.
