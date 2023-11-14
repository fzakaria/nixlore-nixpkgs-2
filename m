From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Tue, 14 Nov 2023 22:23:16 +0000
Message-ID: <253179.rc1393382766@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.1fb2ef092cbb@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.1fb2ef092cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1393382766
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgff/package.nix b/pkgs/by-name/li/libgff/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {

You should use the new [`finalAttrs`](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) idiom.
