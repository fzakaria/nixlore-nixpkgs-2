From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grilo: add darwin support
Date: Fri, 21 Oct 2022 23:25:13 +0000
Message-ID: <196850.rc1002254381@nixpkgs.nixlore.dev>
In-Reply-To: <196850.rc1000096868@nixpkgs.nixlore.dev>
References: <196850@nixpkgs.nixlore.dev> <196850.rc1000096868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196850#discussion_r1002254381
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grilo/default.nix b/pkgs/development/libraries/grilo/default.nix
> @@ -34,6 +34,11 @@ stdenv.mkDerivation rec {
>      sha256 = "81Ks9zZlZpk0JwY2/t5mtS2mgB/iD2OMQEirJnhXey0=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace src/meson.build \

https://gitlab.gnome.org/GNOME/grilo/-/merge_requests/96
