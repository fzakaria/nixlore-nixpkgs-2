From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Fri, 03 Feb 2023 05:45:48 +0000
Message-ID: <212199.rc1095376432@nixpkgs.nixlore.dev>
In-Reply-To: <212199.patch.eca30e7730f7@nixpkgs.nixlore.dev>
References: <212199@nixpkgs.nixlore.dev> <212199.patch.eca30e7730f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199#discussion_r1095376432
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/miriway.nix b/nixos/modules/programs/miriway.nix
> @@ -0,0 +1,62 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

Avoid these globally scoped `with`, they make codes hard to read.
