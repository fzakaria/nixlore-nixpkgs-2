From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: update current lts versions of ubuntu/debian
Date: Thu, 27 May 2021 01:03:44 +0000
Message-ID: <124544.rc640219008@nixpkgs.nixlore.dev>
In-Reply-To: <124544.patch.eb0034927d08@nixpkgs.nixlore.dev>
References: <124544@nixpkgs.nixlore.dev> <124544.patch.eb0034927d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124544#discussion_r640219008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -929,119 +890,117 @@ rec {
> [...]
> -      fullName = "Debian 8.11 Jessie (amd64)";
> +    debian9x86_64 = {
> +      name = "debian-9.13-stretch-amd64";
> +      fullName = "Debian 9.13 Stretch (amd64)";
>        packagesList = fetchurl {
> -        url = "mirror://debian/dists/jessie/main/binary-amd64/Packages.xz";
> -        sha256 = "09y1mv4kqllhxpk1ibjsyl5jig5bp0qxw6pp4sn56rglrpygmn5x";
> +        url = "http://snapshot.debian.org/archive/debian/20210526T143040Z/dists/stretch/main/binary-amd64/Packages.xz";

```suggestion
        url = "https://snapshot.debian.org/archive/debian/20210526T143040Z/dists/stretch/main/binary-amd64/Packages.xz";
```
