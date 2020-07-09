From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-taquin: 3.36.3 -> 3.36.4
Date: Thu, 09 Jul 2020 20:41:54 +0000
Message-ID: <92776.rc452477875@nixpkgs.nixlore.dev>
In-Reply-To: <92776.patch.412c75d47325@nixpkgs.nixlore.dev>
References: <92776@nixpkgs.nixlore.dev> <92776.patch.412c75d47325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92776#discussion_r452477875
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/games/gnome-taquin/default.nix b/pkgs/desktops/gnome-3/games/gnome-taquin/default.nix
> @@ -5,11 +5,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gnome-taquin";
> -  version = "3.36.3";
> +  version = "3.36.4";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gnome-taquin/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnome/sources//${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
```
