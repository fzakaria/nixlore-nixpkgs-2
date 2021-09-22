From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: 0.4 -> 0.5
Date: Wed, 22 Sep 2021 19:49:24 +0000
Message-ID: <138980.rc714260074@nixpkgs.nixlore.dev>
In-Reply-To: <138980.patch.4735d5bec28f@nixpkgs.nixlore.dev>
References: <138980@nixpkgs.nixlore.dev> <138980.patch.4735d5bec28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138980#discussion_r714260074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/illum/default.nix b/pkgs/tools/system/illum/default.nix
> @@ -1,18 +1,18 @@
> -{ lib, stdenv, fetchgit, pkg-config, ninja, libevdev, libev }:
> +{ lib, stdenv, fetchgit, pkg-config, ninja, libevdev, libev, udev }:
>  
>  stdenv.mkDerivation {
> -  version = "0.4";
> +  version = "0.5";
>    pname = "illum";

```suggestion
  pname = "illum";
  version = "0.5";
```
