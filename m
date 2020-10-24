From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: name -> pname
Date: Sat, 24 Oct 2020 20:25:17 +0000
Message-ID: <101582.rc511510948@nixpkgs.nixlore.dev>
In-Reply-To: <101582.patch.9769d1e6fcfd@nixpkgs.nixlore.dev>
References: <101582@nixpkgs.nixlore.dev> <101582.patch.9769d1e6fcfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101582#discussion_r511510948
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hdparm/default.nix b/pkgs/os-specific/linux/hdparm/default.nix
> @@ -1,12 +1,12 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "hdparm-9.58";
> +  pname = "hdparm";
> +  version = "9.58";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/hdparm/${name}.tar.gz";
> +    url = "mirror://sourceforge/hdparm/hdparm-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
```
