From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.40.2 -> 1.44.1
Date: Fri, 27 Aug 2021 23:06:22 +0000
Message-ID: <135900.rc697759093@nixpkgs.nixlore.dev>
In-Reply-To: <135900.patch.df7d6a48f0a9@nixpkgs.nixlore.dev>
References: <135900@nixpkgs.nixlore.dev> <135900.patch.df7d6a48f0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135900#discussion_r697759093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
> @@ -12,19 +12,19 @@ assert javaSupport -> jdk != null;
> [...]
>    pname = "libguestfs";
> -  version = "1.40.2";
> +  version = "1.44.1";
>  
>    src = fetchurl {
> -    url = "https://libguestfs.org/download/1.40-stable/${pname}-${version}.tar.gz";
> -    sha256 = "ad6562c48c38e922a314cb45a90996843d81045595c4917f66b02a6c2dfe8058";
> +    url = "https://libguestfs.org/download/1.44-stable/${pname}-${version}.tar.gz";

```suggestion
    url = "https://libguestfs.org/download/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
```
