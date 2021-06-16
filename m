From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 12:32:47 +0000
Message-ID: <126894.rc652642716@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652642716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/uisp/default.nix b/pkgs/development/tools/misc/uisp/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -  name = "uisp-20050207";
> +stdenv.mkDerivation rec {
> +  pname = "uisp";
> +  version = "20050207";
>  
>    src = fetchurl {
> -    url = "http://mirror.switch.ch/mirror/gentoo/distfiles/uisp-20050207.tar.gz";
> +    url = "https://mirror.switch.ch/mirror/gentoo/distfiles/${pname}-${version}.tar.gz";

This link seems to be dead. Website points to `https://savannah.nongnu.org/download/uisp/uisp-20050207.tar.gz`, which works.
