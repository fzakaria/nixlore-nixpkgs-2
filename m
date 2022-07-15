From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapian: 1.4.19 -> 1.4.20
Date: Fri, 15 Jul 2022 14:27:17 +0000
Message-ID: <181467.rc922220999@nixpkgs.nixlore.dev>
In-Reply-To: <181467.patch.fdcc07c8cead@nixpkgs.nixlore.dev>
References: <181467@nixpkgs.nixlore.dev> <181467.patch.fdcc07c8cead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181467#discussion_r922220999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xapian/tools/omega/default.nix b/pkgs/development/libraries/xapian/tools/omega/default.nix
> @@ -1,15 +1,15 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "xapian-omega";
>    inherit (xapian) version;
>  
>    src = fetchurl {
>      url = "https://oligarchy.co.uk/xapian/${version}/xapian-omega-${version}.tar.xz";
> -    sha256 = "0zji8ckp4h5xdy2wbir3lvk680w1g1l4h5swmaxsx7ah12lkrjcr";
> +    sha256 = "Cf19bGCzlP0A2EcAZJlpofzDqiuIuyxsoiD9+o0liB8=";

```suggestion
    sha256 = "sha256-Cf19bGCzlP0A2EcAZJlpofzDqiuIuyxsoiD9+o0liB8=";
```
or
```suggestion
    hash = "sha256-Cf19bGCzlP0A2EcAZJlpofzDqiuIuyxsoiD9+o0liB8=";
```
