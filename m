From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 11 Feb 2024 04:55:57 +0000
Message-ID: <216245.rc1485463243@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1485463243
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,51 @@
> +{ config
> +, lib
> +, pkgs
> +, ...
> +}:
> +with lib; let

again uses of `with` such as this are would be nice to have removed, `inherits` is usually a much better solution.
