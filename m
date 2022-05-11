From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: allow instances without timers and simplify
Date: Wed, 11 May 2022 21:57:15 +0000
Message-ID: <164883.rc870786576@nixpkgs.nixlore.dev>
In-Reply-To: <164883.rc870761455@nixpkgs.nixlore.dev>
References: <164883@nixpkgs.nixlore.dev> <164883.rc870761455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164883#discussion_r870786576
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -1,18 +1,21 @@
>  { config, pkgs, lib, ... }:
> +
> +with lib;

Fixed.
