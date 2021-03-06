From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zs-wait4host: init at 0.3.2
Date: Sat, 06 Mar 2021 05:11:18 +0000
Message-ID: <115225.rc588834535@nixpkgs.nixlore.dev>
In-Reply-To: <115225.rc588833299@nixpkgs.nixlore.dev>
References: <115225@nixpkgs.nixlore.dev> <115225.rc588833299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115225#discussion_r588834535
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zs-wait4host/default.nix b/pkgs/tools/networking/zs-wait4host/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, coreutils
> +, fetchurl
> +, fping
> +, lib
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {

This probably also applies to https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/text/zstxtns-utils/default.nix.
