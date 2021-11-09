From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Tue, 09 Nov 2021 14:14:51 +0000
Message-ID: <145194.rc745655806@nixpkgs.nixlore.dev>
In-Reply-To: <145194.patch.ee28fba41dad@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev> <145194.patch.ee28fba41dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#discussion_r745655806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, makeWrapper, darwin, bootstrap-chicken ? null }:
> +{ lib, stdenv, fetchurl, makeWrapper, targetPlatform, hostPlatform, darwin, bootstrap-chicken ? null }:

I would prefer if we wouldn't allow override to null here.
