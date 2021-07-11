From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Sun, 11 Jul 2021 20:46:30 +0000
Message-ID: <129904.rc667533411@nixpkgs.nixlore.dev>
In-Reply-To: <129904.patch.95172d9ebefc@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.patch.95172d9ebefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r667533411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idutils/default.nix b/pkgs/tools/misc/idutils/default.nix
> @@ -1,27 +1,31 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "idutils-4.6";
> +  pname = "idutils";
> +  version = "4.6";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/idutils/${name}.tar.xz";
> +    url = "mirror://gnu/idutils/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnu/idutils/idutils-${version}.tar.xz";
```
