From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos: reduce build time dependency graph
Date: Wed, 17 Feb 2021 09:03:19 +0000
Message-ID: <113378.rc577435172@nixpkgs.nixlore.dev>
In-Reply-To: <113378.patch.d03a9c48fba6@nixpkgs.nixlore.dev>
References: <113378@nixpkgs.nixlore.dev> <113378.patch.d03a9c48fba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113378#discussion_r577435172
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/genkfs/default.nix b/pkgs/development/tools/knightos/genkfs/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, asciidoc }:
> +{ lib, stdenv, fetchFromGitHub, cmake, libxslt, asciidoc }:

```suggestion
{ lib, stdenv, fetchFromGitHub, asciidoc, cmake, libxslt }:
```
