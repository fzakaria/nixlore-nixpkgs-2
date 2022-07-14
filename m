From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Thu, 14 Jul 2022 02:32:35 +0000
Message-ID: <158793.rc920697570@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc861759749@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc861759749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r920697570
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, python39Packages, python39, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "keyd";
> +  version = "2.2.5-beta";

2.4.1 was just merged.
