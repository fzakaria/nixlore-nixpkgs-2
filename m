From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molsketch: init at 0.7.3
Date: Mon, 02 Jan 2023 17:35:44 +0000
Message-ID: <208367.rc1060143301@nixpkgs.nixlore.dev>
In-Reply-To: <208367.rc1060120939@nixpkgs.nixlore.dev>
References: <208367@nixpkgs.nixlore.dev> <208367.rc1060120939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208367#discussion_r1060143301
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/molsketch/default.nix b/pkgs/applications/editors/molsketch/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, mkDerivation, fetchgit, cmake, pkg-config, hicolor-icon-theme, openbabel, desktop-file-utils, qttranslations }:
> +
> +mkDerivation {
> +  pname = "molsketch";
> +  version = "unstable-2022-09-18";

I believe this is the same revision as the latest stable (?).  I didn't want to use the tarballs and instead directly get the source from git, but upstream didn't have a tag for the stable release.
