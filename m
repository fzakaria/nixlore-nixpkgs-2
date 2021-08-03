From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/misc: replace name with pname&version
Date: Tue, 03 Aug 2021 11:30:54 +0000
Message-ID: <132359.rc681672955@nixpkgs.nixlore.dev>
In-Reply-To: <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
References: <132359@nixpkgs.nixlore.dev> <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132359#discussion_r681672955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pg_top/default.nix b/pkgs/tools/misc/pg_top/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "pg_top-3.7.0";
> +  pname = "pg_top";
> +  version = "3.7.0";
>  
>    src = fetchurl {
> -    url = "http://pgfoundry.org/frs/download.php/1781/${name}.tar.gz";
> +    url = "http://pgfoundry.org/frs/download.php/1781/pg_top-${version}.tar.gz";

```suggestion
    url = "https://pgfoundry.org/frs/download.php/1781/pg_top-${version}.tar.gz";
```
