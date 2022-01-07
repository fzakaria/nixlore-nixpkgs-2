From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 12:41:24 +0000
Message-ID: <150548.rc780239561@nixpkgs.nixlore.dev>
In-Reply-To: <150548.patch.4909a1558256@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.patch.4909a1558256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r780239561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -0,0 +1,43 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Might be cleaner to use explicit `lib.` prefix, see https://nix.dev/anti-patterns/language#with-attrset-expression.
