From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 16:03:35 +0000
Message-ID: <215211.rc1100354514@nixpkgs.nixlore.dev>
In-Reply-To: <215211.rc1099523697@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.rc1099523697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1100354514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -40,37 +37,28 @@ stdenv.mkDerivation rec {
> [...]
>      gdk-pixbuf
> -    gtk3
> +    gtk4
>      libnotify
>      gpgme
>      libgcrypt
>      libsoup
> -    pcre

It is not a hard config check but pkg-config spits some errors out which don't make the build fail. I'd rather left it then trying to figure out what would break by removing it. There are other warnings related to glib dependencies, too.
