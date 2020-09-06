From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:33:48 +0000
Message-ID: <97256.rc484089841@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc484087501@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc484087501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484089841
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -43,8 +44,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> +    "--with-cinnamon=${cinnamon.cinnamon-common.version}"

We're just pulling in version, so there's no way the whole thing gets added, I think
