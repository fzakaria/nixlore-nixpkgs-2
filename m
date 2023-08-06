From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gst_all_1.gst-plugins-good: add temporary patch for qt5
Date: Sun, 06 Aug 2023 14:37:30 +0000
Message-ID: <247430.rc1285227455@nixpkgs.nixlore.dev>
In-Reply-To: <247430.rc1285162782@nixpkgs.nixlore.dev>
References: <247430@nixpkgs.nixlore.dev> <247430.rc1285162782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247430#discussion_r1285227455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -60,6 +61,16 @@ stdenv.mkDerivation rec {
>      hash = "sha256-tnsxMTpUxpKbgpadQdPP3y9Y21c/tfSR5rul2ErqB3g=";
>    };
>  
> +  patches = lib.optionals qt5Support [

I think it's more important to add the Qt variant to standard test set when you touch this package.
