From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuredatastudio: 1.17.1 > 1.26.0
Date: Fri, 05 Mar 2021 03:24:20 +0000
Message-ID: <112139.rc588004742@nixpkgs.nixlore.dev>
In-Reply-To: <112139.patch.e6ac9ab5e8df@nixpkgs.nixlore.dev>
References: <112139@nixpkgs.nixlore.dev> <112139.patch.e6ac9ab5e8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112139#discussion_r588004742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -38,7 +84,7 @@ stdenv.mkDerivation rec {
>      at-spi2-atk
>    ];
>  
> -  phases = "unpackPhase fixupPhase";
> +  phases = "unpackPhase installPhase";

Please do not overwrite phases and disable the ones you do not need.
