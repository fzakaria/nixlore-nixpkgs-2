From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 12.4.0 -> 12.4.1
Date: Mon, 19 Jun 2023 19:26:53 +0000
Message-ID: <238545.rc1234397567@nixpkgs.nixlore.dev>
In-Reply-To: <238545.patch.1a3c2c360e25@nixpkgs.nixlore.dev>
References: <238545@nixpkgs.nixlore.dev> <238545.patch.1a3c2c360e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238545#discussion_r1234397567
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/armadillo/default.nix b/pkgs/development/libraries/armadillo/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "armadillo";
> -  version = "12.4.0";
> +  version = "12.4.1";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/arma/armadillo-${version}.tar.xz";
> -    sha256 = "sha256-mQUoJ4HO0/mXabDkWnBey1AZLKFiIwBwezMC6hZ9yIM=";
> +    sha256 = "sha256-gSdjXSffuZb6tJXeb/nOhL2bXgTePAA3/CrG3pbc85c=";

```suggestion
    hash = "sha256-gSdjXSffuZb6tJXeb/nOhL2bXgTePAA3/CrG3pbc85c=";
```
