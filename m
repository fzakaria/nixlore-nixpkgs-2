From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cjs upgrade
Date: Tue, 29 Sep 2020 07:18:19 +0000
Message-ID: <99008.rc496470266@nixpkgs.nixlore.dev>
In-Reply-To: <99008.rc496469007@nixpkgs.nixlore.dev>
References: <99008@nixpkgs.nixlore.dev> <99008.rc496469007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99008#discussion_r496470266
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -17,26 +15,51 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "cjs";
> -  version = "4.6.0";
> +  version = "4.6.0-gjs-1.66.0";
>  
>    src = fetchFromGitHub {
> -    owner = "linuxmint";
> +    owner = "leigh123linux";

You should grab https://github.com/linuxmint/cjs/pull/84 as a patch.
