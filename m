From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 11 May 2021 20:14:59 +0000
Message-ID: <116365.rc630510290@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623384297@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623384297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r630510290
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eclib/default.nix b/pkgs/development/libraries/eclib/default.nix
> @@ -14,7 +14,7 @@ assert withFlint -> flint != null;
>  
>  stdenv.mkDerivation rec {
>    pname = "eclib";
> -  version = "20210223"; # upgrade might break the sage interface
> +  version = "20190909"; # upgrade might break the sage interface

Ah I see, so you were already working with upstream. In that case only the comment regarding a comment ( ;) ) remains, but that will probably [soon](https://github.com/nixos/nixpkgs/pull/122592#issuecomment-838648807) be obsolete anyway. If you do end up opening a PR for the update, I think it would  be a good idea to add a disclaimer that explains the "version tag vs release" situation.

Good work :)
