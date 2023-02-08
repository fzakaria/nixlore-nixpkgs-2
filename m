From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 01:23:15 +0000
Message-ID: <215211.rc1099522643@nixpkgs.nixlore.dev>
In-Reply-To: <215211.patch.23a2446c564f@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.patch.23a2446c564f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1099522643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -40,37 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> +    gtk4
>      libnotify
>      gpgme
>      libgcrypt
>      libsoup
> -    pcre
> -    libepoxy
> -    at-spi2-core

atk is only used in gtk3, not gtk4.
