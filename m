From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Mon, 27 Jul 2020 08:21:53 +0000
Message-ID: <93793.rc460723881@nixpkgs.nixlore.dev>
In-Reply-To: <93793.patch.3317b289b976@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev> <93793.patch.3317b289b976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#discussion_r460723881
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/farge/default.nix b/pkgs/applications/graphics/farge/default.nix
> @@ -0,0 +1,31 @@
> +{ config, lib, pkgs, stdenv, fetchFromGitHub, waylandSupport ? true

You don't need config and pkgs as function arguments here. config isn't used at all, and instead of pkgs, you can directly have bash, imagemagick, slurp, grim, wl-clipboard and feh as arguments.
