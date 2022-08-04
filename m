From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: add darwin support
Date: Thu, 04 Aug 2022 13:26:05 +0000
Message-ID: <184309.rc937779033@nixpkgs.nixlore.dev>
In-Reply-To: <184309.rc937764169@nixpkgs.nixlore.dev>
References: <184309@nixpkgs.nixlore.dev> <184309.rc937764169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184309#discussion_r937779033
X-GitHub-Login: wegank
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

Just want to confirm that GitHub does cache the file even if I force push something.
