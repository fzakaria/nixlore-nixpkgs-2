From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Tue, 07 Nov 2023 02:45:35 +0000
Message-ID: <260902.rc1384287154@nixpkgs.nixlore.dev>
In-Reply-To: <260902@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1384287154
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchurl, autoconf, automake, pkg-config, glib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "preload";
> +  version = "0.6.4";
> +
> +  src = fetchzip {

CI failed because `fetchzip` is not in the scope.
