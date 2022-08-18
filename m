From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg/xdg-open: init
Date: Thu, 18 Aug 2022 16:59:43 +0000
Message-ID: <187293.rc949390535@nixpkgs.nixlore.dev>
In-Reply-To: <187293.patch.2106a5838072@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev> <187293.patch.2106a5838072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293#discussion_r949390535
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/xdg-open.nix b/nixos/modules/config/xdg/xdg-open.nix
> @@ -0,0 +1,44 @@
> +{ config, pkgs, lib, ... }:
> +let
> +  cfg = config.xdg.xdg-open;
> +  implementations = {

TODO: make this support custom impl packages, this approach isn't great
