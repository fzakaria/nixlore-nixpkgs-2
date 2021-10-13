From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-desktop: init at 3.5.7
Date: Wed, 13 Oct 2021 12:11:29 +0000
Message-ID: <141362.rc727994938@nixpkgs.nixlore.dev>
In-Reply-To: <141362.rc727118690@nixpkgs.nixlore.dev>
References: <141362@nixpkgs.nixlore.dev> <141362.rc727118690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141362#discussion_r727994938
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
> @@ -0,0 +1,58 @@
> +{ lib, stdenv, pkgs, fetchurl }:
> + let
> +     libPathNative  = {packages}: lib.makeLibraryPath packages;
> + in
> + stdenv.mkDerivation rec {
> +     name = "rocketchat-desktop";
> +     pname = "rocketchat-desktop";
> +     version = "3.5.7";

Haven't found anything about nixpkgs-fmt in nixpkgs manual or CONTRIBUTING.md. Probably info about codestyle and linter should be added there.
