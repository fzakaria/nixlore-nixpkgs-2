From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixing some URLs
Date: Mon, 26 Oct 2020 01:25:19 +0000
Message-ID: <101569.rc511679506@nixpkgs.nixlore.dev>
In-Reply-To: <101569.patch.0f0a6ee9b7b3@nixpkgs.nixlore.dev>
References: <101569@nixpkgs.nixlore.dev> <101569.patch.0f0a6ee9b7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101569#discussion_r511679506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/babl/default.nix b/pkgs/development/libraries/babl/default.nix
> @@ -33,9 +33,9 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Image pixel format conversion library";
> -    homepage = "http://gegl.org/babl/";
> -    license = licenses.gpl3;
> -    maintainers = with stdenv.lib.maintainers; [ jtojnar ];
> +    homepage = "https://gegl.org/babl/";
> +    license = licenses.gpl3Plus;

Looks like it is actually `lgpl3Plus`: https://gegl.org/babl/index.html#Copyright
