From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:10:15 +0000
Message-ID: <97256.rc484087501@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.1e605712d2f4@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.1e605712d2f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484087501
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -43,8 +44,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> +    "--with-cinnamon=${cinnamon.cinnamon-common.version}"

This means gnome users of the theme will now have the cinnamon closure. Perhaps there should be split versions of a generic arc theme?
