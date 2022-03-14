From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Mon, 14 Mar 2022 17:51:35 +0000
Message-ID: <163582.rc826229619@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.7b4607f83fd9@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.7b4607f83fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r826229619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/s3gof3r/default.nix b/pkgs/tools/networking/s3gof3r/default.nix
> @@ -1,17 +1,24 @@
> -{ lib, buildGoPackage, fetchgit }:
> +{ lib, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {
>    pname = "s3gof3r";
> -  version = "20151109-${lib.strings.substring 0 7 rev}";
> -  rev = "31603a0dc94aefb822bfe2ceea75a6be6013b445";
> +  version = "unstable-2015-11-09";

```suggestion
  version = "0.5.0";
```
