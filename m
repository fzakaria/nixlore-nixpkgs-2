From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposurgeon: 3.44 -> 4.26
Date: Mon, 17 May 2021 17:06:42 +0000
Message-ID: <122854.rc633707919@nixpkgs.nixlore.dev>
In-Reply-To: <122854.patch.374ce1b1af33@nixpkgs.nixlore.dev>
References: <122854@nixpkgs.nixlore.dev> <122854.patch.374ce1b1af33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122854#discussion_r633707919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/reposurgeon/default.nix b/pkgs/applications/version-management/reposurgeon/default.nix
> @@ -1,60 +1,39 @@
> -{ lib, stdenv, fetchurl, makeWrapper, python27Packages, git
> -, docbook_xml_dtd_412, docbook_xsl, asciidoc, xmlto, pypy
> +{ lib, stdenv, fetchurl, makeWrapper, buildGoModule, git
> +, asciidoctor, ruby
>  , breezy ? null, cvs ? null, darcs ? null, fossil ? null
>  , mercurial ? null, monotone ? null, rcs ? null
>  , subversion ? null, cvs_fast_export ? null }:

```suggestion
, breezy, cvs, darcs, fossil, mercurial, monotone, rcs, subversion, cvs_fast_export
}:
```
