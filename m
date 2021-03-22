From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wimlib: 1.13.2 -> 1.13.3
Date: Mon, 22 Mar 2021 00:06:20 +0000
Message-ID: <115720.rc598361246@nixpkgs.nixlore.dev>
In-Reply-To: <115720.rc591186983@nixpkgs.nixlore.dev>
References: <115720@nixpkgs.nixlore.dev> <115720.rc591186983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115720#discussion_r598361246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wimlib/default.nix b/pkgs/tools/archivers/wimlib/default.nix
> @@ -8,15 +8,15 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = [ openssl fuse libxml2 ntfs3g ];
>  
>    src = fetchurl {
>      url = "https://wimlib.net/downloads/${pname}-${version}.tar.gz";
> -    sha256 = "0id9ym3hzij4kpdrk0sz3ijxp5r0z1md5jch83pml9hdy1zbx5bj";
> +    sha256 = "sha256-igdB0H2TFHNbBAzqYWj22vGsHHLTUNcD8oaxGBNd+n4=";

This is done all over the place. https://search.nix.gsc.io/?q=sha256%20%3D%20%22sha256-&i=nope&files=&repos= counts over 1600 ocurences.
