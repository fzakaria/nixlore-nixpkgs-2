From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elfkickers: 3.1a -> 3.2
Date: Fri, 09 Jul 2021 10:42:25 +0000
Message-ID: <124178.rc666855305@nixpkgs.nixlore.dev>
In-Reply-To: <124178.patch.c9c86723e070@nixpkgs.nixlore.dev>
References: <124178@nixpkgs.nixlore.dev> <124178.patch.c9c86723e070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124178#discussion_r666855305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfkickers/default.nix b/pkgs/development/tools/misc/elfkickers/default.nix
> @@ -2,22 +2,22 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "elfkickers";
> -  version = "3.1a";
> +  version = "3.2";
>  
>    src = fetchurl {
>      url = "http://www.muppetlabs.com/~breadbox/pub/software/ELFkickers-${version}.tar.gz";

```suggestion
    url = "https://www.muppetlabs.com/~breadbox/pub/software/ELFkickers-${version}.tar.gz";
```
