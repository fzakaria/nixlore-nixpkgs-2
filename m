From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.15.0 -> 0.15.1
Date: Wed, 22 Feb 2023 07:11:24 +0000
Message-ID: <214385.rc1113915624@nixpkgs.nixlore.dev>
In-Reply-To: <214385.rc1096595504@nixpkgs.nixlore.dev>
References: <214385@nixpkgs.nixlore.dev> <214385.rc1096595504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214385#discussion_r1113915624
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -37,11 +39,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "spice";
> -  version = "0.15.0";
> +  version = "0.15.1";
>  
> -  src = fetchurl {
> +  src = fetchzip {

See https://discourse.nixos.org/t/github-archive-checksums-may-change/25108 for another reason to prefer specialised fetchers over `fetchurl`.
