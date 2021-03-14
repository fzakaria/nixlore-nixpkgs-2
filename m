From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-igd: 0.2.5 -> 1.2.0
Date: Sun, 14 Mar 2021 00:24:13 +0000
Message-ID: <116118.rc593819593@nixpkgs.nixlore.dev>
In-Reply-To: <116118.patch.4693291f6259@nixpkgs.nixlore.dev>
References: <116118@nixpkgs.nixlore.dev> <116118.patch.4693291f6259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116118#discussion_r593819593
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp-igd/default.nix b/pkgs/development/libraries/gupnp-igd/default.nix
> @@ -62,7 +55,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Library to handle UPnP IGD port mapping";
>      homepage = "http://www.gupnp.org/";
> -    license = licenses.lgpl21;
> +    license = licenses.lgpl21Only;

https://gitlab.gnome.org/GNOME/gupnp-igd/-/blob/d0ecd7812b5c99e5f31fba0a707724c1dce1f94a/libgupnp-igd/gupnp-simple-igd.c#L9-11
