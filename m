From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Wed, 23 Mar 2022 01:59:30 +0000
Message-ID: <165297.rc832771875@nixpkgs.nixlore.dev>
In-Reply-To: <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
References: <165297@nixpkgs.nixlore.dev> <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165297#discussion_r832771875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
> @@ -35,12 +35,11 @@ assert spiceSupport -> (
> [...]
> -  baseName = "virt-viewer";
> +  pname = "virt-viewer";
>    version = "11.0";
> -  name = "${baseName}-${version}";
>  
>    src = fetchurl {
> -    url = "http://virt-manager.org/download/sources/${baseName}/${name}.tar.xz";
> +    url = "http://virt-manager.org/download/sources/virt-viewer/virt-viewer-${version}.tar.xz";

```suggestion
    url = "https://releases.pagure.org/virt-viewer/virt-viewer-${version}.tar.xz";
```
