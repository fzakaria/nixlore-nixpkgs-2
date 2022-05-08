From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sun, 08 May 2022 19:27:55 +0000
Message-ID: <171959.rc867532442@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867532442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -66,15 +71,23 @@ let
> [...]
>  stdenv.mkDerivation rec {
>    pname = "arrow-cpp";
> -  version = "7.0.0";
> +  version = "8.0.0";
>  
>    src = fetchurl {
>      url =
>        "mirror://apache/arrow/arrow-${version}/apache-arrow-${version}.tar.gz";

```suggestion
    url = "mirror://apache/arrow/arrow-${version}/apache-arrow-${version}.tar.gz";
```
