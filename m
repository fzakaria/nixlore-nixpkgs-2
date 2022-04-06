From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KACST TrueType Arabic fonts
Date: Wed, 06 Apr 2022 01:08:14 +0000
Message-ID: <166166.rc843378888@nixpkgs.nixlore.dev>
In-Reply-To: <166166.patch.37f9102a1deb@nixpkgs.nixlore.dev>
References: <166166@nixpkgs.nixlore.dev> <166166.patch.37f9102a1deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166166#discussion_r843378888
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kacst/default.nix b/pkgs/data/fonts/kacst/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchurl, lib }:
> +
> +stdenv.mkDerivation {

This should fix the `ofborg-eval` error:
- https://gist.github.com/d9e9aa333422ecd0d134b69d96859663

```suggestion
stdenv.mkDerivation rec {
```
