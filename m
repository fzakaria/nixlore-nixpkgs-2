From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 01:16:31 +0000
Message-ID: <215211.rc1099517619@nixpkgs.nixlore.dev>
In-Reply-To: <215211.rc1099486965@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.rc1099486965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1099517619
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

![image](https://user-images.githubusercontent.com/7258858/217403562-5e39563b-f83d-4b0a-8385-b1a95a253238.png)


The about screen now works without this dependency and I also couldn't find any reference of it in the source code anymore.
