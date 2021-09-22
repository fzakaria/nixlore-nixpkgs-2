From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eccodes: 2.12.5 -> 2.23.0
Date: Wed, 22 Sep 2021 20:26:52 +0000
Message-ID: <138706.rc714284869@nixpkgs.nixlore.dev>
In-Reply-To: <138706.patch.ce598b2dd104@nixpkgs.nixlore.dev>
References: <138706@nixpkgs.nixlore.dev> <138706.patch.ce598b2dd104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138706#discussion_r714284869
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
> @@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
>                    openjpeg
>                    libpng
>                    gfortran
> +                  perl

Is it possible this is just used at build-time and should therefore be in `nativeBuildInputs`?
