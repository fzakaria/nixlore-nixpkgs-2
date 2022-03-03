From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Thu, 03 Mar 2022 13:14:19 +0000
Message-ID: <157087.rc818642990@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.5c029ba214cd@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.5c029ba214cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r818642990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alglib/default.nix b/pkgs/development/libraries/alglib/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchurl, cmake, clang }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "alglib3";
> +  version = "3.18.0";
> +
> +  src = fetchurl {
> +    url = "http://www.alglib.net/translator/re/alglib-${version}.cpp.gpl.tgz";

```suggestion
    url = "https://www.alglib.net/translator/re/alglib-${version}.cpp.gpl.tgz";
```
