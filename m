From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20180827 -> unstable-2021-02-15, fix noweb and nawk cross-complation
Date: Wed, 10 Mar 2021 20:54:45 +0000
Message-ID: <114657.rc591864229@nixpkgs.nixlore.dev>
In-Reply-To: <114657.patch.d3c32a980b14@nixpkgs.nixlore.dev>
References: <114657@nixpkgs.nixlore.dev> <114657.patch.d3c32a980b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114657#discussion_r591864229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, gawk, groff, icon-lang ? null }:
> +{ lib, stdenv, fetchFromGitHub, nawk, groff, icon-lang ? null }:

```suggestion
{ lib, stdenv, fetchFromGitHub, nawk, groff, icon-lang }:
```
