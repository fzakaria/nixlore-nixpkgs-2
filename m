From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Thu, 18 Feb 2021 23:17:45 +0000
Message-ID: <111864.rc578814761@nixpkgs.nixlore.dev>
In-Reply-To: <111864.patch.2c3ad4ef9c57@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev> <111864.patch.2c3ad4ef9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#discussion_r578814761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -1,31 +1,66 @@
> -{ lib, stdenv, fetchurl, jre, makeWrapper }:
> +{ lib, stdenv, callPackage, fetchurl, fetchFromGitHub, leiningen, openjdk11

```suggestion
{ lib, stdenv, callPackage, fetchFromGitHub, leiningen, openjdk11
```
