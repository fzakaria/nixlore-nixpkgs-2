From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 7.0.0 -> 8.0.0
Date: Sun, 08 May 2022 18:04:56 +0000
Message-ID: <171874.rc867524159@nixpkgs.nixlore.dev>
In-Reply-To: <171874.patch.315002db4e19@nixpkgs.nixlore.dev>
References: <171874@nixpkgs.nixlore.dev> <171874.patch.315002db4e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171874#discussion_r867524159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -69,21 +70,21 @@ let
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
