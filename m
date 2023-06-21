From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 13:32:18 +0000
Message-ID: <238777.rc1237010629@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235711528@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235711528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237010629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm_es/default.nix b/pkgs/os-specific/linux/esdm_es/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "esdm_es";
> +  version = "unstable-2023-06-19-${kernel.version}";
> +
> +  src = fetchFromGitHub {

Just re-use src or is that not possible?
