From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:18:40 +0000
Message-ID: <126894.rc651378638@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651378638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valkyrie/default.nix b/pkgs/development/tools/analysis/valkyrie/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "valkyrie-2.0.0";
> +  pname = "valkyrie";
> +  version = "2.0.0";
>  
>    src = fetchurl {
> -    url = "http://valgrind.org/downloads/${name}.tar.bz2";
> +    url = "http://valgrind.org/downloads/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://valgrind.org/downloads/${pname}-${version}.tar.bz2";
```
