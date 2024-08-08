From: "r17x" <r17x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Thu, 08 Aug 2024 16:58:46 +0000
Message-ID: <209794.rc1709926621@nixpkgs.nixlore.dev>
In-Reply-To: <209794.rc1503303647@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.rc1503303647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1709926621
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenvNoCC, fetchurl, undmg, ... }:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "xbar";
> +  version = "2.1.7-beta";
> +  src = fetchurl {

Done
