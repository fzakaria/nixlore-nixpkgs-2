From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 10 Jan 2023 19:49:55 +0000
Message-ID: <209638.rc1066249720@nixpkgs.nixlore.dev>
In-Reply-To: <209638.patch.2e7c15c76fbd@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev> <209638.patch.2e7c15c76fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#discussion_r1066249720
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchurl, cmake, extra-cmake-modules, pkg-config, fcitx5, anthy, gettext }:
> +
> +stdenv.mkDerivation rec {

Make sure to add new packages to `pkgs/top-level/all-packages.nix` with a statement like `fcitx5-anthy = callPackage ../tools/inputmethods/fcitx5/fcitx5-anthy.nix { };` so they can be reachable as `fcitx5-anthy`
