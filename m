From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: add darwin support
Date: Thu, 04 Aug 2022 20:05:38 +0000
Message-ID: <184309.rc938203688@nixpkgs.nixlore.dev>
In-Reply-To: <184309.rc937764169@nixpkgs.nixlore.dev>
References: <184309@nixpkgs.nixlore.dev> <184309.rc937764169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184309#discussion_r938203688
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

> It has not been merged yet.


That's alright


> Just want to confirm that GitHub does cache the file even if I force push something.

but not if you clone master. There it is not included.
