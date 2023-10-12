From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/projecteur: init
Date: Thu, 12 Oct 2023 17:46:38 +0000
Message-ID: <260702.rc1357185883@nixpkgs.nixlore.dev>
In-Reply-To: <260702.rc1357166786@nixpkgs.nixlore.dev>
References: <260702@nixpkgs.nixlore.dev> <260702.rc1357166786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260702#discussion_r1357185883
X-GitHub-Login: drupol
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

Good remark... I have no clue on that.
