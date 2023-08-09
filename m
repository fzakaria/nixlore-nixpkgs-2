From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: enable check phase
Date: Wed, 09 Aug 2023 10:57:47 +0000
Message-ID: <247815.rc1288309747@nixpkgs.nixlore.dev>
In-Reply-To: <247815.rc1287814961@nixpkgs.nixlore.dev>
References: <247815@nixpkgs.nixlore.dev> <247815.rc1287814961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247815#discussion_r1288309747
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -22,8 +23,21 @@ stdenv.mkDerivation rec {
> [...]
> +    pkg-config
> +    libtool
> +  ];
> +  buildInputs = [
> +    libtermkey
> +    unibilium
> +  ];
> +  checkInputs = [ perl ];

Fixed
