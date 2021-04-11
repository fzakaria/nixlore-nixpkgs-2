From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 14:22:58 +0000
Message-ID: <119096.rc611196238@nixpkgs.nixlore.dev>
In-Reply-To: <119096.patch.77c103298c81@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.patch.77c103298c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r611196238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -1,15 +1,15 @@
> -{ lib, stdenv, fetchurl, autoreconfHook,
> -  gzip, bzip2, pkg-config, flex, check,
> +{ lib, stdenv, fetchurl, nixosTests, autoreconfHook,
> +  pkg-config, flex, check,
>    pam, coreutils
>  }:

```suggestion
{ lib, stdenv, fetchurl, nixosTests, autoreconfHook
, pkg-config, flex, check, pam, coreutils
}:
```
