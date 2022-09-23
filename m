From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyafaray: 3.5.1 -> unstable-2022-09-17
Date: Fri, 23 Sep 2022 19:40:06 +0000
Message-ID: <192645.rc979012794@nixpkgs.nixlore.dev>
In-Reply-To: <192645.rc979008365@nixpkgs.nixlore.dev>
References: <192645@nixpkgs.nixlore.dev> <192645.rc979008365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192645#discussion_r979012794
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/yafaray-core/default.nix b/pkgs/tools/graphics/yafaray-core/default.nix
> @@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
>        homepage = "http://www.yafaray.org";
>        maintainers = with maintainers; [ hodapp ];
>        license = licenses.lgpl21;
> -      platforms = [ "x86_64-linux" ];
> +      platforms = [ "x86_64-linux" "aarch64-linux" ];
> +      broken = !stdenv.isAarch64 && stdenv.isLinux; # at 2022-09-23

Done
