From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:56:44 +0000
Message-ID: <127003.rc652829394@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652829394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sbc/default.nix b/pkgs/development/libraries/sbc/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "sbc-1.4";
> +  pname = "sbc";
> +  version = "1.4";
>  
>    src = fetchurl {
> -    url = "http://www.kernel.org/pub/linux/bluetooth/${name}.tar.xz";
> +    url = "http://www.kernel.org/pub/linux/bluetooth/${pname}-${version}.tar.xz";

```suggestion
    url = "https://www.kernel.org/pub/linux/bluetooth/${pname}-${version}.tar.xz";
```
