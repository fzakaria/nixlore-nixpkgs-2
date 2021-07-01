From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] change various expressions to use pname and version
Date: Thu, 01 Jul 2021 05:26:54 +0000
Message-ID: <128843.rc661984791@nixpkgs.nixlore.dev>
In-Reply-To: <128843.patch.5ec78c03ce0e@nixpkgs.nixlore.dev>
References: <128843@nixpkgs.nixlore.dev> <128843.patch.5ec78c03ce0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128843#discussion_r661984791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/editorconfig-core-c/default.nix b/pkgs/development/tools/misc/editorconfig-core-c/default.nix
> @@ -1,14 +1,15 @@
>  { lib, stdenv, fetchgit, cmake, pcre, doxygen }:
>  
>  stdenv.mkDerivation rec {
> -  name = "editorconfig-core-c-${meta.version}";
> +
> +  pname = "editorconfig-core-c";

```suggestion
  pname = "editorconfig-core-c";
```
