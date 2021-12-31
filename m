From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 18:18:18 +0000
Message-ID: <152982.rc777041929@nixpkgs.nixlore.dev>
In-Reply-To: <152982@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982#discussion_r777041929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/gnu_shepherd/default.nix b/pkgs/misc/gnu_shepherd/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchurl, guile, pkg-config }:
> +
> +stdenv.mkDerivation {
> +  pname = "gnu-shepherd";
> +  version = "0.8.1";
> +
> +  src = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/shepherd/shepherd-0.8.1.tar.gz";

```suggestion
    url = "https://ftp.gnu.org/gnu/shepherd/shepherd-${version}.tar.gz";
```
