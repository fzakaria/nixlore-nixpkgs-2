From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: 10.36 -> 10.37
Date: Mon, 20 Sep 2021 23:05:06 +0000
Message-ID: <138733.rc712572552@nixpkgs.nixlore.dev>
In-Reply-To: <138733.patch.04b176df0093@nixpkgs.nixlore.dev>
References: <138733@nixpkgs.nixlore.dev> <138733.patch.04b176df0093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138733#discussion_r712572552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
> @@ -1,30 +1,33 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "pcre2";
> -  version = "10.36";
> +  version = "10.37";
>    src = fetchurl {
>      url = "https://ftp.pcre.org/pub/pcre/${pname}-${version}.tar.bz2";
> -    sha256 = "0p3699msps07p40g9426lvxa3b41rg7k2fn7qxl2jm0kh4kkkvx9";
> +    hash = "sha256-TZWpbouAUpiTtFYr4SZI15i5V7G6Gq45YGu8KrlW0nA=";

```suggestion
    sha256 = "sha256-TZWpbouAUpiTtFYr4SZI15i5V7G6Gq45YGu8KrlW0nA=";
```
