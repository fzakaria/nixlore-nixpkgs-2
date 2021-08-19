From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: 5.5.2.5 -> 5.5.2.11
Date: Thu, 19 Aug 2021 19:36:20 +0000
Message-ID: <134393.rc692425856@nixpkgs.nixlore.dev>
In-Reply-To: <134393.patch.514c8569aaab@nixpkgs.nixlore.dev>
References: <134393@nixpkgs.nixlore.dev> <134393.patch.514c8569aaab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134393#discussion_r692425856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
> @@ -1,40 +1,45 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, stdenv, fetchurl, cctools, fixDarwinDylibNames }:
>  
>  stdenv.mkDerivation rec {
>  
>    pname = "lp_solve";

```suggestion
stdenv.mkDerivation rec {
  pname = "lp_solve";
```
