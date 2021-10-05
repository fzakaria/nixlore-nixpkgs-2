From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucx: 1.11.1 -> 1.11.2, rdma-core: 36.0 -> 37.0
Date: Tue, 05 Oct 2021 08:30:43 +0000
Message-ID: <140527.rc722010128@nixpkgs.nixlore.dev>
In-Reply-To: <140527.patch.9b31a0eeb0bf@nixpkgs.nixlore.dev>
References: <140527@nixpkgs.nixlore.dev> <140527.patch.9b31a0eeb0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140527#discussion_r722010128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -2,18 +2,16 @@
>  , pandoc, ethtool, iproute2, libnl, udev, python3, perl
>  } :
>  
> -let
> -  version = "36.0";
>  
> -in stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

👍🏼
