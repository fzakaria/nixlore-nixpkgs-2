From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 01:14:01 +0000
Message-ID: <215211.rc1099515733@nixpkgs.nixlore.dev>
In-Reply-To: <215211.rc1099486965@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.rc1099486965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1099515733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -40,37 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> -    pcre
> -    libepoxy
> -    at-spi2-core
> -    dbus
> +    pcre2
>      icu
>      libsignal-protocol-c
> -    librsvg

I build the update and tested things. Since upstream switched to gtk4 there are now unused packages which I wanted to remove.

I also added comments to some of the none obvious ones, to make sure we know why we need them.
