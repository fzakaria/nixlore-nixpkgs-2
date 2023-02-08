From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 11:16:51 +0000
Message-ID: <215211.rc1099992272@nixpkgs.nixlore.dev>
In-Reply-To: <215211.rc1099523697@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.rc1099523697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1099992272
X-GitHub-Login: alyssais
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

Hmm, should we ask upstream about this one? (PR to remove the pkg-config check, maybe?)
