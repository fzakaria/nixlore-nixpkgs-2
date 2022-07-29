From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:24:59 +0000
Message-ID: <170215.rc933327453@nixpkgs.nixlore.dev>
In-Reply-To: <170215.patch.aeae5ca56212@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.patch.aeae5ca56212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933327453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goffice/default.nix b/pkgs/development/libraries/goffice/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libxslt librsvg ];
>  
>    enableParallelBuilding = true;
> -  doCheck = !stdenv.hostPlatform.isPower64;
> +  doCheck = true;

```suggestion
```
that should be the default, right?
