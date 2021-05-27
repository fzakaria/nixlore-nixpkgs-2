From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: update current lts versions of ubuntu/debian
Date: Thu, 27 May 2021 01:03:52 +0000
Message-ID: <124544.rc640219051@nixpkgs.nixlore.dev>
In-Reply-To: <124544.patch.eb0034927d08@nixpkgs.nixlore.dev>
References: <124544@nixpkgs.nixlore.dev> <124544.patch.eb0034927d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124544#discussion_r640219051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -929,119 +890,117 @@ rec {
> [...]
> -      fullName = "Debian 8.11 Jessie (i386)";
> +    debian9i386 = {
> +      name = "debian-9.13-stretch-i386";
> +      fullName = "Debian 9.13 Stretch (i386)";
>        packagesList = fetchurl {
> -        url = "mirror://debian/dists/jessie/main/binary-i386/Packages.xz";
> -        sha256 = "0adblarhx50yga900il6m25ng0csa81i3wid1dxxmydbdmri7v7d";
> +        url = "http://snapshot.debian.org/archive/debian/20210526T143040Z/dists/stretch/main/binary-i386/Packages.xz";

```suggestion
        url = "https://snapshot.debian.org/archive/debian/20210526T143040Z/dists/stretch/main/binary-i386/Packages.xz";
```
