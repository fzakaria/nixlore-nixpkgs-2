From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:57:54 +0000
Message-ID: <127003.rc652830376@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652830376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libshout/default.nix b/pkgs/development/libraries/libshout/default.nix
> @@ -4,10 +4,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "libshout-2.4.5";
> +  pname = "libshout";
> +  version = "2.4.5";
>  
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/libshout/${name}.tar.gz";
> +    url = "http://downloads.xiph.org/releases/libshout/${pname}-${version}.tar.gz";

```suggestion
    url = "https://downloads.xiph.org/releases/libshout/${pname}-${version}.tar.gz";
```
