From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/static-web-server: create module which uses upstream systemd units
Date: Mon, 26 Jun 2023 23:44:52 +0000
Message-ID: <226977.rc1242945244@nixpkgs.nixlore.dev>
In-Reply-To: <226977.patch.61cb4170fdd0@nixpkgs.nixlore.dev>
References: <226977@nixpkgs.nixlore.dev> <226977.patch.61cb4170fdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226977#discussion_r1242945244
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/static-web-server.nix b/nixos/modules/services/web-servers/static-web-server.nix
> @@ -0,0 +1,70 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

would be nice to remove this
