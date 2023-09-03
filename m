From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yazi: init
Date: Sun, 03 Sep 2023 08:19:11 +0000
Message-ID: <253071.rc1314172098@nixpkgs.nixlore.dev>
In-Reply-To: <253071.patch.6b2934d6e906@nixpkgs.nixlore.dev>
References: <253071@nixpkgs.nixlore.dev> <253071.patch.6b2934d6e906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253071#discussion_r1314172098
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
> @@ -0,0 +1,49 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Can you try to remove this? There is an effort to remove such wide-scoped `with` statements.
