From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cjs upgrade
Date: Wed, 30 Sep 2020 13:19:06 +0000
Message-ID: <99008.rc497502123@nixpkgs.nixlore.dev>
In-Reply-To: <99008.rc496469007@nixpkgs.nixlore.dev>
References: <99008@nixpkgs.nixlore.dev> <99008.rc496469007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99008#discussion_r497502123
X-GitHub-Login: mkg20001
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

The patch is quite gigantic. There have been some problems with renames not being applied in previous patches I applied, so I decided to use that approach as it seems saner.
