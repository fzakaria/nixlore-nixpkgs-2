From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eccodes: 2.12.5 -> 2.23.0
Date: Thu, 23 Sep 2021 13:03:29 +0000
Message-ID: <138706.rc714774615@nixpkgs.nixlore.dev>
In-Reply-To: <138706.rc714284869@nixpkgs.nixlore.dev>
References: <138706@nixpkgs.nixlore.dev> <138706.rc714284869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138706#discussion_r714774615
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
> @@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
>                    openjpeg
>                    libpng
>                    gfortran
> +                  perl

I could not find anything about that upstream, but putting perl in `nativeBuildInputs` works aswell and at least the `grib_ls` binary works fine, so I guess it is just used at build time. I'll update the PR.
