From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 01 Nov 2023 07:58:02 +0000
Message-ID: <231951.rc1378493033@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1378462801@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1378462801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1378493033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-config/default.nix b/pkgs/development/libraries/gnu-config/default.nix
> @@ -23,6 +23,10 @@ in stdenv.mkDerivation {
>    pname = "gnu-config";
>    version = "2023-09-19";
>  
> +  patches = [
> +    ./support-uefi-triples.patch
> +  ];
> +

Pushed a17e894deec18892c1c930f293733517dfdb51cf to this branch to drop the patch.  Speeds up CI since `gnu-config` is part of `stdenv`.
