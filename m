From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:45:06 +0000
Message-ID: <218265.rc1123974115@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.d378cc6fb23d@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.d378cc6fb23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123974115
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -1,11 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, which, cudaPackages, addOpenGLRunpath }:
> +{ lib
> +, stdenv

should this also be called `backendStdenv` for consistency?
