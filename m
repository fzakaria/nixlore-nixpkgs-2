From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 22 Jun 2023 07:53:52 +0000
Message-ID: <238777.rc1238145282@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235711528@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235711528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1238145282
X-GitHub-Login: ORichterSec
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

I have changed it in esdm-es/default.nix in commit https://github.com/NixOS/nixpkgs/pull/238777/commits/7dab9541778a79c20bc135cfc2a8fcafa2adcaf5. Is that what you had in mind?
