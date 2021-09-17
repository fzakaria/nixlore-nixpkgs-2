From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: 5.1.1 -> unstable-2020-12-04
Date: Fri, 17 Sep 2021 16:17:40 +0000
Message-ID: <136637.rc711188569@nixpkgs.nixlore.dev>
In-Reply-To: <136637.rc711165259@nixpkgs.nixlore.dev>
References: <136637@nixpkgs.nixlore.dev> <136637.rc711165259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136637#discussion_r711188569
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
> @@ -1,52 +1,39 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "alliance";
> -  version = "5.1.1";
> -
> -  src = fetchurl {
> -    url = "http://www-asim.lip6.fr/pub/alliance/distribution/5.0/${pname}-${version}.tar.bz2";
> -    sha256 = "046c9qwl1vbww0ljm4xyxf5jpz9nq62b2q0wdz9xjimgh4c207w1";
> +  version = "unstable-2020-12-04";

Fixed.
