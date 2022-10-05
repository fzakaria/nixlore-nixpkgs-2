From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.6 -> 7.0
Date: Wed, 05 Oct 2022 16:42:36 +0000
Message-ID: <184247.rc988133370@nixpkgs.nixlore.dev>
In-Reply-To: <184247.patch.744e7b269e71@nixpkgs.nixlore.dev>
References: <184247@nixpkgs.nixlore.dev> <184247.patch.744e7b269e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184247#discussion_r988133370
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -111,13 +111,13 @@ in {
> [...]
> +    version = "7.0";
>      module = "SweetHome3D";
>      description = "Design and visualize your future home";
>      license = lib.licenses.gpl2Plus;
>      src = fetchurl {
>        url = "mirror://sourceforge/sweethome3d/${module}-${version}-src.zip";
> -      sha256 = "sha256-CnVXpmodmyoZdqmt7OgRyzuLeDhkPhrAS/CldFM8SQs=";
> +      sha256 = "sha256-rw0siWBfUwVqGZaF26Ih3BP8/wCL55vzoEY+dCZrhAM=";

```suggestion
      hash = "sha256:1ah6ngwbl7757yjsfg6vmq1x1y3qicd24yphq25sy6wznr9zz6zl";
```
