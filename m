From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:17:23 +0000
Message-ID: <126993.rc652845968@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.7a945d8e45c0@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.7a945d8e45c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652845968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ilixi/default.nix b/pkgs/development/libraries/ilixi/default.nix
> @@ -4,10 +4,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "ilixi-1.0.0";
> +  pname = "ilixi";
> +  version = "1.0.0";
>  
>    src = fetchurl {
> -    url = "http://www.directfb.org/downloads/Libs/${name}.tar.gz";
> +    url = "http://www.directfb.org/downloads/Libs/${pname}-${version}.tar.gz";

No longer available and redirects to the root of the homepage.
