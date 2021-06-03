From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liquidwar: fix build
Date: Thu, 03 Jun 2021 14:18:08 +0000
Message-ID: <125480.rc644833467@nixpkgs.nixlore.dev>
In-Reply-To: <125480.patch.ced07f41360e@nixpkgs.nixlore.dev>
References: <125480@nixpkgs.nixlore.dev> <125480.patch.ced07f41360e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125480#discussion_r644833467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/liquidwar/default.nix b/pkgs/games/liquidwar/default.nix
> @@ -25,6 +26,8 @@ stdenv.mkDerivation rec {
>      libtool readline
>    ];
>  
> +  nativeBuildInputs = [ pkg-config ];
> +
>    hardeningDisable = [ "format" ];

Can you take a look at if this can be removed?
