From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: fix "common.sh: line 94: unshare: command not found"
Date: Sat, 27 Feb 2021 23:52:14 +0000
Message-ID: <114602.rc584206842@nixpkgs.nixlore.dev>
In-Reply-To: <114602.patch.96a62db50e1b@nixpkgs.nixlore.dev>
References: <114602@nixpkgs.nixlore.dev> <114602.patch.96a62db50e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114602#discussion_r584206842
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -10,7 +10,7 @@ let
>  
>  common =
>    { lib, stdenv, perl, curl, bzip2, sqlite, openssl ? null, xz
> -  , bash, coreutils, gzip, gnutar
> +  , bash, coreutils, utillinux, gzip, gnutar

```suggestion
  , bash, coreutils, util-linux, gzip, gnutar
```
