From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Sun, 07 Aug 2022 05:36:16 +0000
Message-ID: <185503.rc939610100@nixpkgs.nixlore.dev>
In-Reply-To: <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r939610100
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,75 @@
> +{ fetchFromGitHub, fetchurl, lib, rustPlatform, stdenv,
> +  clang, cmake, darwin, llvmPackages, perl, protobuf }:

```suggestion
{ lib
, perl
, fetchurl
, stdenv
, clang
, cmake
, darwin
, protobuf
, rustPlatform
, llvmPackages
, fetchFromGitHub
}:
```
