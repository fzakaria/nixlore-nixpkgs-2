From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic: 1.9.0 -> 2021-05-21
Date: Sat, 22 May 2021 14:56:12 +0000
Message-ID: <123928.rc637413541@nixpkgs.nixlore.dev>
In-Reply-To: <123928.patch.5a4401044d9a@nixpkgs.nixlore.dev>
References: <123928@nixpkgs.nixlore.dev> <123928.patch.5a4401044d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123928#discussion_r637413541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
> @@ -1,33 +1,56 @@
> -{ lib, stdenv, fetchurl, gtk-engine-murrine }:
> +{ lib, stdenv, fetchFromGitHub, gtk-engine-murrine }:
>  
>  stdenv.mkDerivation rec {
>    pname = "nordic";
> -  version = "1.9.0";
> +  version = "2021-05-21";

```suggestion
  version = "unstable-2021-05-21";
```
