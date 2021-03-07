From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:39:47 +0000
Message-ID: <114449.rc588961812@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.1845b0533da0@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.1845b0533da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-utils.nix b/pkgs/development/compilers/gerbil/gerbil-utils.nix
> @@ -1,19 +1,17 @@
> -{ lib, fetchFromGitHub, gerbil-unstable, gerbil-support, gambit-support }:
> -
> -gerbil-support.gerbilPackage {
> +{ lib, fetchFromGitHub, ... }:
> +{

```suggestion
{ lib, fetchFromGitHub }:

{
```
