From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:41:17 +0000
Message-ID: <114449.rc588961921@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.48a88b6f0002@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.48a88b6f0002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/smug-gerbil.nix b/pkgs/development/compilers/gerbil/smug-gerbil.nix
> @@ -1,21 +1,16 @@
> -{ pkgs, lib, fetchFromGitHub, gerbil-unstable, gerbil-support, gambit-support }:
> -
> -gerbil-support.gerbilPackage {
> +{ lib, fetchFromGitHub, ... }:
> +{

```suggestion
{ lib, fetchFromGitHub }:

{
```
