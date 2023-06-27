From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 27 Jun 2023 13:08:57 +0000
Message-ID: <238777.rc1243707679@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1243522930@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1243522930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1243707679
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm-es/default.nix b/pkgs/os-specific/linux/esdm-es/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod, esdm }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "esdm-es";
> +  version = "0.6.0";

Incorporated this change in commit https://github.com/NixOS/nixpkgs/pull/238777/commits/fdd5a583debf3198a7e994d13cb5bbced87a7db0
