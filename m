From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: Init at 1.1.0-dev
Date: Sun, 07 Feb 2021 15:52:05 +0000
Message-ID: <112309.rc571637606@nixpkgs.nixlore.dev>
In-Reply-To: <112309.patch.44b06c618b85@nixpkgs.nixlore.dev>
References: <112309@nixpkgs.nixlore.dev> <112309.patch.44b06c618b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112309#discussion_r571637606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sharness/default.nix b/pkgs/development/libraries/sharness/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, fetchurl
> +, perl
> +, perlPackages
> +, sharnessExtensions ? {} }:
> +let
> +  inherit (lib) mapAttrsToList optionalString;
> +
> +in stdenv.mkDerivation rec {

```suggestion

stdenv.mkDerivation rec {
```
