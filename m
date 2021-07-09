From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: init at <unversioned>
Date: Fri, 09 Jul 2021 06:50:59 +0000
Message-ID: <129696.rc666713476@nixpkgs.nixlore.dev>
In-Reply-To: <129696.rc666690415@nixpkgs.nixlore.dev>
References: <129696@nixpkgs.nixlore.dev> <129696.rc666690415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129696#discussion_r666713476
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

No need, we already use nixos-option without version number: https://github.com/nix-community/home-manager/blob/06ee8ec8dfc4554c374052cd7b7083765748af99/home-manager/default.nix#L14-L15

So I'd be happy to remove the version number.
