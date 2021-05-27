From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: update current lts versions of ubuntu/debian
Date: Thu, 27 May 2021 01:03:35 +0000
Message-ID: <124544.rc640218966@nixpkgs.nixlore.dev>
In-Reply-To: <124544.patch.eb0034927d08@nixpkgs.nixlore.dev>
References: <124544@nixpkgs.nixlore.dev> <124544.patch.eb0034927d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124544#discussion_r640218966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -929,119 +890,117 @@ rec {
> [...]
> -      fullName = "Debian 9.8 Stretch (i386)";
> +    debian10i386 = {
> +      name = "debian-10.9-buster-i386";
> +      fullName = "Debian 10.9 Buster (i386)";
>        packagesList = fetchurl {
> -        url = "http://snapshot.debian.org/archive/debian/20200301T030401Z/dists/stretch/main/binary-i386/Packages.xz";
> -        sha256 = "1jglr1d1jys3xddp8f7w9j05db39fah8xy4gfkpqbd1b5d2caslz";
> +        url = "http://snapshot.debian.org/archive/debian/20210526T143040Z/dists/buster/main/binary-i386/Packages.xz";

```suggestion
        url = "https://snapshot.debian.org/archive/debian/20210526T143040Z/dists/buster/main/binary-i386/Packages.xz";
```
