From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapian: 1.4.19 -> 1.4.20
Date: Fri, 15 Jul 2022 14:27:28 +0000
Message-ID: <181467.rc922221200@nixpkgs.nixlore.dev>
In-Reply-To: <181467.patch.fdcc07c8cead@nixpkgs.nixlore.dev>
References: <181467@nixpkgs.nixlore.dev> <181467.patch.fdcc07c8cead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181467#discussion_r922221200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xapian/default.nix b/pkgs/development/python-modules/xapian/default.nix
> @@ -13,7 +13,7 @@ buildPythonPackage rec {
>  
>    src = fetchurl {
>      url = "https://oligarchy.co.uk/xapian/${version}/xapian-bindings-${version}.tar.xz";
> -    sha256 = "0j9awiiw9zf97r60m848absq43k37gghpyw7acxqjazfzd71fxvm";
> +    sha256 = "eGzCjQVmCyJ5VEE68OL2bk6tKgbT322rrqSERUtgHvU=";

```suggestion
    sha256 = "sha256-eGzCjQVmCyJ5VEE68OL2bk6tKgbT322rrqSERUtgHvU=";
```
same here
