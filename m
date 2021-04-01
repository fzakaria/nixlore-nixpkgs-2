From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 13:25:24 +0000
Message-ID: <118192.rc605655441@nixpkgs.nixlore.dev>
In-Reply-To: <118192.rc605631406@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.rc605631406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605655441
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +let
> +  cfg = config.services.moodle-dl;
> +  moodle-dl-json = pkgs.writeText "moodle-dl.json" (builtins.toJSON cfg.config);

Cool! I didn't know this existed. I'll be definitely using this more
