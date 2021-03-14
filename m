From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libtiff: fix two security issues
Date: Sun, 14 Mar 2021 05:14:51 +0000
Message-ID: <116280.rc593844085@nixpkgs.nixlore.dev>
In-Reply-To: <116280.patch.3f40a5fec5a4@nixpkgs.nixlore.dev>
References: <116280@nixpkgs.nixlore.dev> <116280.patch.3f40a5fec5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116280#discussion_r593844085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -19,6 +20,19 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "dev" "out" "man" "doc" ];
>  
> +  patches = [
> +    (fetchpatch {

Both patches are merged so I think it should be alright to fetch a MR but individual commits are usually preferable.
