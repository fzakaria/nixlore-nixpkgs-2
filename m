From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: add darwin support
Date: Thu, 04 Aug 2022 13:12:31 +0000
Message-ID: <184309.rc937764169@nixpkgs.nixlore.dev>
In-Reply-To: <184309.patch.944a51a7a5cc@nixpkgs.nixlore.dev>
References: <184309@nixpkgs.nixlore.dev> <184309.patch.944a51a7a5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184309#discussion_r937764169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libportal/default.nix b/pkgs/development/libraries/libportal/default.nix
> @@ -29,6 +29,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-wDDE43UC6FBgPYLS+WWExeheURCH/3fCKu5oJg7GM+A=";
>    };
>  
> +  patches = [
> +    # https://github.com/flatpak/libportal/pull/106
> +    ./fix-build-on-darwin.patch

Like I wrote earlier ideally we want to fetchpatch this. or is there something that prevents it?
