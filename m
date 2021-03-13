From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: substitute secrets in config file at runtime
Date: Sat, 13 Mar 2021 10:23:50 +0000
Message-ID: <112966.rc593732764@nixpkgs.nixlore.dev>
In-Reply-To: <112966.rc593731039@nixpkgs.nixlore.dev>
References: <112966@nixpkgs.nixlore.dev> <112966.rc593731039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112966#discussion_r593732764
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -1,23 +1,23 @@
> -{ config, pkgs, lib, ... }:
> +{ config, pkgs, lib, utils, ... }:

Oh, nothing. I tried to use `utils.genJqSecretReplacementSnippet`, but it didn't work out.
