From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickstack: init at unstable-2021-01-26
Date: Fri, 14 Oct 2022 11:59:58 +0000
Message-ID: <190335.rc995681649@nixpkgs.nixlore.dev>
In-Reply-To: <190335.patch.563733036d51@nixpkgs.nixlore.dev>
References: <190335@nixpkgs.nixlore.dev> <190335.patch.563733036d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190335#discussion_r995681649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quickstack/default.nix b/pkgs/development/tools/quickstack/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, libiberty, libelf, binutils-unwrapped, zlib }:
> +stdenv.mkDerivation {

```suggestion
{ stdenv, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, libiberty, libelf, binutils-unwrapped, zlib }:

stdenv.mkDerivation {
```
