From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Sun, 20 Jun 2021 16:33:45 +0000
Message-ID: <127003.rc654959304@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.3196682098e7@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.3196682098e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r654959304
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
> +    url = "http://liblqr.wikidot.com/local--files/en:download-page/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://liblqr.wdfiles.com/local--files/en%3Adownload-page/${pname}-${version}.tar.bz2";
```
