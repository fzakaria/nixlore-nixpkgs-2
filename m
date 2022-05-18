From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Wed, 18 May 2022 21:52:22 +0000
Message-ID: <163226.rc876411918@nixpkgs.nixlore.dev>
In-Reply-To: <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r876411918
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/persistent-evdev.nix b/nixos/modules/services/misc/persistent-evdev.nix
> @@ -0,0 +1,64 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Please try to avoid this: https://nix.dev/anti-patterns/language#with-attrset-expression
