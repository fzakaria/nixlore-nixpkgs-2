From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 01:21:58 +0000
Message-ID: <201027.rc1166180152@nixpkgs.nixlore.dev>
In-Reply-To: <201027.rc1165983546@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.rc1165983546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1166180152
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/packages/libdeflate/default.nix b/pkgs/development/compilers/flutter/packages/libdeflate/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libdeflate";

Ah my bad, it has been updated. I'll use it.
