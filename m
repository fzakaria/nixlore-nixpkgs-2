From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-unikey: init at 5.0.7
Date: Mon, 24 Jan 2022 21:12:53 +0000
Message-ID: <154699.rc791154949@nixpkgs.nixlore.dev>
In-Reply-To: <154699.rc791115064@nixpkgs.nixlore.dev>
References: <154699@nixpkgs.nixlore.dev> <154699.rc791115064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154699#discussion_r791154949
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, extra-cmake-modules, fcitx5, fcitx5-qt
> +, ninja, gettext, qt5 }:

Good catch, thank you!
