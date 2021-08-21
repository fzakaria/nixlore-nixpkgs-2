From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.11 -> 3.0.13
Date: Sat, 21 Aug 2021 09:17:43 +0000
Message-ID: <133543.rc693329847@nixpkgs.nixlore.dev>
In-Reply-To: <133543.patch.8cb4bf629d93@nixpkgs.nixlore.dev>
References: <133543@nixpkgs.nixlore.dev> <133543.patch.8cb4bf629d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133543#discussion_r693329847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
> @@ -4,21 +4,13 @@ with lib;
> [...]
>      url = "mirror://sourceforge/gnu-efi/${pname}-${version}.tar.bz2";
> -    sha256 = "1ffnc4xbzfggs37ymrgfx76j56kk2644c081ivhr2bjkla9ag3gj";
> +    sha256 = "sha256-L8z3FSecRu5pxIWRhq+BUNB6E/TRmHblRZzWW+gtO30=";
>    };
>  
> -  patches = [
> -    # Fix build on armv6l
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
