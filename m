From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposurgeon: 3.44 -> 4.26
Date: Mon, 24 May 2021 20:38:01 +0000
Message-ID: <122854.rc638256363@nixpkgs.nixlore.dev>
In-Reply-To: <122854.rc637464687@nixpkgs.nixlore.dev>
References: <122854@nixpkgs.nixlore.dev> <122854.rc637464687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122854#discussion_r638256363
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/reposurgeon/default.nix b/pkgs/applications/version-management/reposurgeon/default.nix
> @@ -1,60 +1,40 @@
> [...]
> -, breezy ? null, cvs ? null, darcs ? null, fossil ? null
> -, mercurial ? null, monotone ? null, rcs ? null
> -, subversion ? null, cvs_fast_export ? null }:
> +{ lib, stdenv, fetchurl, makeWrapper, buildGoModule, git
> +, asciidoctor, ruby
> +}:
>  
>  with stdenv; with lib;

applied
