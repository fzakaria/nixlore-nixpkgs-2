From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 09 Nov 2021 21:10:39 +0000
Message-ID: <145205.rc746048594@nixpkgs.nixlore.dev>
In-Reply-To: <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
References: <145205@nixpkgs.nixlore.dev> <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145205#discussion_r746048594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pgf/3.x.nix b/pkgs/tools/typesetting/tex/pgf/3.x.nix
> @@ -1,10 +1,11 @@
> -{lib, stdenv, fetchurl, unzip}:
> +{ lib, stdenv, fetchurl, unzip }:
>  
> -stdenv.mkDerivation {
> -  name = "pgf-3.00";
> +stdenv.mkDerivation rec {
> +  pname = "pgf";
> +  version = "3.00";

```suggestion
  version = "3.0.0";
```
