From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.edlib: init at 1.3.9
Date: Tue, 10 Jan 2023 21:18:26 +0000
Message-ID: <192695.rc1066357379@nixpkgs.nixlore.dev>
In-Reply-To: <192695.patch.9317002b858f@nixpkgs.nixlore.dev>
References: <192695@nixpkgs.nixlore.dev> <192695.patch.9317002b858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192695#discussion_r1066357379
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/edlib/default.nix b/pkgs/development/libraries/science/biology/edlib/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "edlib";
> +  version = "unstable-2021-08-20";

Why not use the latest release?
