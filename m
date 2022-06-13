From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Mon, 13 Jun 2022 16:10:11 +0000
Message-ID: <176819.rc895899885@nixpkgs.nixlore.dev>
In-Reply-To: <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r895899885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,23 @@
> +{ cmake, fetchFromGitHub, lib, pkgconfig, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fastfetch";
> +  version = "1.5.3";
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

Canonical src is written before and passed.
