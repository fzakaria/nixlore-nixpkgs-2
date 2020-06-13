From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kristall: init at 0.2
Date: Sat, 13 Jun 2020 14:07:36 +0000
Message-ID: <90226.rc439741796@nixpkgs.nixlore.dev>
In-Reply-To: <90226.patch.f330b6925834@nixpkgs.nixlore.dev>
References: <90226@nixpkgs.nixlore.dev> <90226.patch.f330b6925834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90226#discussion_r439741796
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/kristall/default.nix b/pkgs/applications/networking/browsers/kristall/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, qmake, qtbase, qtmultimedia, wrapQtAppsHook }:
> +
> +stdenv.mkDerivation rec {

I believe it is preferable to use `mkDerivation` in place of `stdenv.mkDerivation` (and add `mkDerivation` to the argument list).

See https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt
