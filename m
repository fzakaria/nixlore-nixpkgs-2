From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Wed, 31 Aug 2022 15:36:39 +0000
Message-ID: <189123.rc959738256@nixpkgs.nixlore.dev>
In-Reply-To: <189123.patch.e13b87c5cd6b@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.patch.e13b87c5cd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r959738256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
> @@ -1,6 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, caddy, asciidoctor
> -, file, lessc, sass, multimarkdown, linkchecker
> -, perlPackages, python3Packages }:
> +{ lib, stdenv, fetchFromGitHub, caddy, asciidoctor, linkchecker, pkgs }:

```suggestion
{ lib, stdenv, fetchFromGitHub, caddy, asciidoctor, linkchecker }:
```
pkgs should not be used as an input unless absolutely required.
