From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbox-agent: init at unstable-2023-03-19
Date: Wed, 08 May 2024 12:11:54 +0000
Message-ID: <244549.rc1593928078@nixpkgs.nixlore.dev>
In-Reply-To: <244549.patch.99fb39712827@nixpkgs.nixlore.dev>
References: <244549@nixpkgs.nixlore.dev> <244549.patch.99fb39712827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244549#discussion_r1593928078
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/netbox-agent.nix b/nixos/modules/services/misc/netbox-agent.nix
> @@ -0,0 +1,80 @@
> +{ config, pkgs, lib, ... }:
> +let
> +  cfg = config.services.netbox-agent;
> +  settingsFormat = pkgs.formats.json {};

There is a `pkgs.formats.yaml`, as you say in the settings option that it will be converted to yaml
