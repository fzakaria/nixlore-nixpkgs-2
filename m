From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TrueType font for Lao language
Date: Wed, 06 Apr 2022 01:12:45 +0000
Message-ID: <167132.rc843380404@nixpkgs.nixlore.dev>
In-Reply-To: <167132.patch.0fac08c0b5ab@nixpkgs.nixlore.dev>
References: <167132@nixpkgs.nixlore.dev> <167132.patch.0fac08c0b5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167132#discussion_r843380404
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lao/default.nix b/pkgs/data/fonts/lao/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, lib }:
> +
> +stdenv.mkDerivation {

This was missed from the previous suggestion.
Needed to access the `version` attr.

```suggestion
stdenv.mkDerivation rec {
```
