From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Thu, 23 Jun 2022 15:12:55 +0000
Message-ID: <178507.rc905150901@nixpkgs.nixlore.dev>
In-Reply-To: <178507.patch.64938ed39181@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.patch.64938ed39181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r905150901
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -1,4 +1,4 @@
> -{ branch ? "stable", pkgs, lib, stdenv }:
> +{ branch ? "stable", pkgs, lib, stdenv, withOpenASAR ? false }:
>  let
>    inherit (pkgs) callPackage fetchurl;

```suggestion
{ branch ? "stable", callPackage, fetchurl, lib, stdenv, withOpenASAR ? false }:
let
```
