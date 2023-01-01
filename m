From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:14:22 +0000
Message-ID: <208483.rc1059693934@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.0c41362df9c9@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.0c41362df9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/libaes_siv/default.nix b/pkgs/misc/urbit/libaes_siv/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, sources, cmake, openssl, enableParallelBuilding ? true }:
> +
> +stdenv.mkDerivation {
> +  name = "libaes_siv";
> +  version = sources.libaes_siv.rev;
> +  src = sources.libaes_siv;

This should ideally be moved into a package set wrapper
