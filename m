From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:00:40 +0000
Message-ID: <127003.rc652832653@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652832653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hawknl/default.nix b/pkgs/development/libraries/hawknl/default.nix
> @@ -1,7 +1,8 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "hawknl-1.68";
> +  pname = "hawknl";
> +  version = "1.68";
>  
>    src = fetchurl {
>      url = "http://urchlay.naptime.net/~urchlay/src/HawkNL168src.zip";

The version number can be substituted with replaceString.
