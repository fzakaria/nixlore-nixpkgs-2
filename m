From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:59:11 +0000
Message-ID: <127003.rc652831439@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.3196682098e7@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.3196682098e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652831439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblqr-1/default.nix b/pkgs/development/libraries/liblqr-1/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "liblqr-1-0.4.2";
> +  pname = "liblqr-1";
> +  version = "0.4.2";
>  
>    src = fetchurl {
> -    url = "${meta.homepage}/local--files/en:download-page/${name}.tar.bz2";
> +    url = "${meta.homepage}/local--files/en:download-page/${pname}-${version}.tar.bz2";

```suggestion
    url = "http://liblqr.wikidot.com/local--files/en:download-page/${pname}-${version}.tar.bz2";
```
