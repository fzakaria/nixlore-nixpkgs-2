From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Thu, 01 Sep 2022 18:02:04 +0000
Message-ID: <187507.rc960959501@nixpkgs.nixlore.dev>
In-Reply-To: <187507.rc959010810@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.rc959010810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r960959501
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
> @@ -0,0 +1,64 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.programs.gamescope;
> +
> +  gamescope = pkgs.gamescope.override {

I can understand that, though for some shell arguments I'd argue any time spend compiling is too much.
