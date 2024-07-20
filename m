From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sat, 20 Jul 2024 21:10:38 +0000
Message-ID: <251687.rc1685536304@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1685523415@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1685523415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1685536304
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,262 @@
> +{ config, lib, pkgs, ... }:

Indeed, `nixfmt-rfc-style` doesn't do any kind of static analysis or similar. It's just for the code style. As of today, I don't know any kind of tool that does that, and I hope it will be available one day. Something similar to `ruff` for python would be very nice.
