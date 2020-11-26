From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32: 20190330 -> 20200907
Date: Thu, 26 Nov 2020 15:35:28 +0000
Message-ID: <103797.rc531106017@nixpkgs.nixlore.dev>
In-Reply-To: <103797.rc528185333@nixpkgs.nixlore.dev>
References: <103797@nixpkgs.nixlore.dev> <103797.rc528185333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103797#discussion_r531106017
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/eduke32/default.nix b/pkgs/games/eduke32/default.nix
> @@ -22,11 +23,12 @@ in stdenv.mkDerivation {
>    inherit version;
>  
>    src = fetchurl {
> -    url = "http://dukeworld.duke4.net/eduke32/synthesis/latest/eduke32_src_${version}-${rev}.tar.xz";
> -    sha256 = "09a7l23i6sygicc82w1in9hjw0jvivlf7q0vw8kcx9j98lm23mkn";
> +    url = "http://dukeworld.duke4.net/eduke32/synthesis/latest/eduke32_src_20200907-9257-93f62bbad.tar.xz"; # Good

Done in #104936.
