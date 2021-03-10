From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20180827 -> unstable-2021-02-15, fix noweb and nawk cross-complation
Date: Wed, 10 Mar 2021 21:33:43 +0000
Message-ID: <114657.rc591887852@nixpkgs.nixlore.dev>
In-Reply-To: <114657.rc591864229@nixpkgs.nixlore.dev>
References: <114657@nixpkgs.nixlore.dev> <114657.rc591864229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114657#discussion_r591887852
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, gawk, groff, icon-lang ? null }:
> +{ lib, stdenv, fetchFromGitHub, nawk, groff, icon-lang ? null }:

:+1: https://github.com/NixOS/nixpkgs/blob/33d6e71133dce3cbd48aa0dd95c945a9f83583bd/pkgs/top-level/all-packages.nix#L12760-L12761
