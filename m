From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vcsh to 2.x
Date: Tue, 07 Sep 2021 09:04:54 +0000
Message-ID: <136720.rc703324531@nixpkgs.nixlore.dev>
In-Reply-To: <136720.patch.074ef76e99b3@nixpkgs.nixlore.dev>
References: <136720@nixpkgs.nixlore.dev> <136720.patch.074ef76e99b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720#discussion_r703324531
X-GitHub-Login: doronbehar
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

@alerque also `vcsh` doesn't need autoconf and automake. I pushed a change to here as well.
