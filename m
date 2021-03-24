From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: use upstream's installer
Date: Wed, 24 Mar 2021 05:19:11 +0000
Message-ID: <117438.rc600181625@nixpkgs.nixlore.dev>
In-Reply-To: <117438.patch.d32901c0fcc7@nixpkgs.nixlore.dev>
References: <117438@nixpkgs.nixlore.dev> <117438.patch.d32901c0fcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117438#discussion_r600181625
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/compsize/default.nix b/pkgs/os-specific/linux/compsize/default.nix
> @@ -13,18 +13,17 @@ stdenv.mkDerivation rec {
> [...]
> -    install -m 0444 compsize.8 $out/share/man/man8
>    '';
>  
>    meta = with lib; {
>      description = "btrfs: Find compression type/ratio on a file or set of files";
> -    homepage    = "https://github.com/kilobyte/compsize";
> -    license     = licenses.gpl2Plus;
> +    homepage = "https://github.com/kilobyte/compsize";

This is a good cleanup, but perhaps we should eliminate the formatting with a force push since eliminating format related merge conflicts is an explicite goal of nixpkgs-fmt.
