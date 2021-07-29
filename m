From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/system: replace name with pname&version
Date: Thu, 29 Jul 2021 11:46:13 +0000
Message-ID: <131710.rc679076333@nixpkgs.nixlore.dev>
In-Reply-To: <131710.rc678618346@nixpkgs.nixlore.dev>
References: <131710@nixpkgs.nixlore.dev> <131710.rc678618346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131710#discussion_r679076333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ts/default.nix b/pkgs/tools/system/ts/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    src = fetchurl {
> -    url = "http://viric.name/~viric/soft/ts/${name}.tar.gz";
> +    url = "https://viric.name/~viric/soft/ts/ts-${version}.tar.gz";

We shouldn't do this all over the place because there is no logical connection between the two values. They are just the same by coincidence and substituting parts of the URL just because we have some variable with the same content is annoying and unnecessary.
