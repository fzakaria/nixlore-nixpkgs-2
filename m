From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:09:52 +0000
Message-ID: <126993.rc652840080@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652840080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfishsound/default.nix b/pkgs/development/libraries/libfishsound/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "libfishsound-1.0.0";
> +  pname = "libfishsound";
> +  version = "1.0.0";
>  
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/libfishsound/${name}.tar.gz";
> +    url = "http://downloads.xiph.org/releases/libfishsound/${pname}-${version}.tar.gz";

```suggestion
    url = "https://downloads.xiph.org/releases/libfishsound/${pname}-${version}.tar.gz";
```
