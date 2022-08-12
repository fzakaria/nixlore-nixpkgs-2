From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scalapack: add darwin support
Date: Fri, 12 Aug 2022 07:55:51 +0000
Message-ID: <186209.rc944207125@nixpkgs.nixlore.dev>
In-Reply-To: <186209.rc944198822@nixpkgs.nixlore.dev>
References: <186209@nixpkgs.nixlore.dev> <186209.rc944198822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186209#discussion_r944207125
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scalapack/default.nix b/pkgs/development/libraries/science/math/scalapack/default.nix
> @@ -73,7 +74,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.netlib.org/scalapack/";
>      description = "Library of high-performance linear algebra routines for parallel distributed memory machines";
>      license = licenses.bsd3;
> -    platforms = [ "x86_64-linux" ];
> -    maintainers = with maintainers; [ costrouc markuskowa ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

done
