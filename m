From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Wed, 29 Jun 2022 18:07:29 +0000
Message-ID: <175335.rc910261045@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc910256538@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc910256538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r910261045
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,157 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.lokinet;
> +  dataDir = "/var/lib/lokinet";

What do you mean ? https://github.com/NixOS/nixpkgs/pull/175335#discussion_r906806366 was about removing the setting.
