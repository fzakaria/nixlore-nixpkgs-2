From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Thu, 23 Dec 2021 05:52:40 +0000
Message-ID: <119856.rc774331711@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.cd67657ae2df@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.cd67657ae2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r774331711
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-common.nix b/nixos/modules/virtualisation/oci-common.nix
> @@ -0,0 +1,57 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.oci;
> +in
> +{
> +  imports = [ ../profiles/qemu-guest.nix ];

what does OCI use from this?
