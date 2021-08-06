From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:41:07 +0000
Message-ID: <132856.rc683985899@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.b1948e56bef3@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.b1948e56bef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683985899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/1.8.nix b/pkgs/development/interpreters/guile/1.8.nix
> @@ -1,13 +1,22 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "guile-1.8.8";
> +  pname = "guile";
> +  version = "1.8.8";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/guile/${name}.tar.gz";
> +    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://gnu/guile/guile-${version}.tar.gz";
```
