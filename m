From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vcsh to 2.x
Date: Tue, 07 Sep 2021 09:41:59 +0000
Message-ID: <136720.rc703353584@nixpkgs.nixlore.dev>
In-Reply-To: <136720.rc703324531@nixpkgs.nixlore.dev>
References: <136720@nixpkgs.nixlore.dev> <136720.rc703324531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720#discussion_r703353584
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

Actually it does use autoconf/automake. Not an run time of course, but that *is* how it builds (that is new in the 2.x release series).
