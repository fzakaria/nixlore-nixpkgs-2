From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gti: refactor installation, install completion
Date: Mon, 23 Jan 2023 21:42:49 +0000
Message-ID: <210682.rc1084593449@nixpkgs.nixlore.dev>
In-Reply-To: <210682.patch.73b7c4aa0fcf@nixpkgs.nixlore.dev>
References: <210682@nixpkgs.nixlore.dev> <210682.patch.73b7c4aa0fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210682#discussion_r1084593449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gti/default.nix b/pkgs/tools/misc/gti/default.nix
> @@ -1,6 +1,8 @@
> -{ lib, stdenv, fetchFromGitHub }:
> -
> -stdenv.mkDerivation rec {
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, installShellFiles
> +}: stdenv.mkDerivation rec {

```suggestion
}:

stdenv.mkDerivation rec {
```
