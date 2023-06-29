From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 29 Jun 2023 14:32:53 +0000
Message-ID: <238777.rc1246707906@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1246404632@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1246404632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1246707906
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm_es/default.nix b/pkgs/os-specific/linux/esdm_es/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod, esdm }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "esdm_es";
> +  version = "${esdm.version}";
> +
> +  src = esdm.src;

Looks better that way. It is now changed to use `inherit`
