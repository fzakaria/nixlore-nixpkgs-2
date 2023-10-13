From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/projecteur: init
Date: Fri, 13 Oct 2023 05:46:37 +0000
Message-ID: <260702.rc1357791967@nixpkgs.nixlore.dev>
In-Reply-To: <260702.rc1357166786@nixpkgs.nixlore.dev>
References: <260702@nixpkgs.nixlore.dev> <260702.rc1357166786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260702#discussion_r1357791967
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/projecteur.nix b/nixos/modules/programs/projecteur.nix
> @@ -0,0 +1,22 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.programs.projecteur;
> +in
> +{
> +  options.programs.projecteur = {

fine for me but I cannot merge anyway and someone with merge rights might have an opinion
