From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:08:25 +0000
Message-ID: <126993.rc652838908@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652838908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lzo/default.nix b/pkgs/development/libraries/lzo/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "lzo-2.10";
> +  pname = "lzo";
> +  version = "2.10";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/download/${name}.tar.gz";
> +    url = "${meta.homepage}/download/${pname}-${version}.tar.gz";

```suggestion
    url = "https://www.oberhumer.com/opensource/lzo/download/${pname}-${version}.tar.gz";
```
