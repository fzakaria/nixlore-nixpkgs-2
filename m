From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:58:27 +0000
Message-ID: <127003.rc652830815@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652830815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liboggz/default.nix b/pkgs/development/libraries/liboggz/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "liboggz-1.1.1";
> +  pname = "liboggz";
> +  version = "1.1.1";
>  
>    src = fetchurl {
> -    url = "http://downloads.xiph.org/releases/liboggz/${name}.tar.gz";
> +    url = "http://downloads.xiph.org/releases/liboggz/${pname}-${version}.tar.gz";

```suggestion
    url = "https://downloads.xiph.org/releases/liboggz/${pname}-${version}.tar.gz";
```
