From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: init at <unversioned>
Date: Fri, 09 Jul 2021 07:09:30 +0000
Message-ID: <129696.rc666722943@nixpkgs.nixlore.dev>
In-Reply-To: <129696.rc666690415@nixpkgs.nixlore.dev>
References: <129696@nixpkgs.nixlore.dev> <129696.rc666690415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129696#discussion_r666722943
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nixos-option/default.nix b/pkgs/tools/misc/nixos-option/default.nix
> @@ -1,6 +1,8 @@
>  {lib, stdenv, boost, cmake, pkg-config, nix, ... }:
> +
>  stdenv.mkDerivation rec {
> -  name = "nixos-option";
> +  pname = "nixos-option";
> +  version = "0.0.20191217";

Removed the version number.
