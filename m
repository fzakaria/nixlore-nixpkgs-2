From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:08:50 +0000
Message-ID: <126993.rc652839289@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652839289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtheora/default.nix b/pkgs/development/libraries/libtheora/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "libtheora-1.1.1";
> +  pname = "libtheora";
> +  version = "1.1.1";
>  
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/theora/${name}.tar.gz";
> +    url = "http://downloads.xiph.org/releases/theora/${pname}-${version}.tar.gz";

```suggestion
    url = "https://downloads.xiph.org/releases/theora/${pname}-${version}.tar.gz";
```
