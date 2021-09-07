From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vcsh to 2.x
Date: Tue, 07 Sep 2021 09:47:55 +0000
Message-ID: <136720.rc703357815@nixpkgs.nixlore.dev>
In-Reply-To: <136720.rc703324531@nixpkgs.nixlore.dev>
References: <136720@nixpkgs.nixlore.dev> <136720.rc703324531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720#discussion_r703357815
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/vcsh/default.nix b/pkgs/applications/version-management/vcsh/default.nix
> @@ -1,26 +1,42 @@
> -{ lib, stdenv, fetchFromGitHub, which, git, ronn, perlPackages }:
> +{ lib, stdenv
> +, fetchurl
> +, makeWrapper
> +, pkg-config
> +, autoconf
> +, automake

Never mind, since a reconf is not needed to configure and build what is in the source dist taraball those shouldn't be needed, cf. https://github.com/NixOS/nixpkgs/pull/136453#issuecomment-914160411
