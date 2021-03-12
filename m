From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Fri, 12 Mar 2021 22:46:36 +0000
Message-ID: <116050.rc593492554@nixpkgs.nixlore.dev>
In-Reply-To: <116050.patch.64ecd414fdea@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev> <116050.patch.64ecd414fdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#discussion_r593492554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/dconf-editor/default.nix b/pkgs/desktops/gnome-3/core/dconf-editor/default.nix
> @@ -3,13 +3,13 @@
> [...]
>    pname = "dconf-editor";
> -  version = "3.38.0";
> +  version = "3.38.2";
>  in stdenv.mkDerivation rec {
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";

```suggestion
    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
```
