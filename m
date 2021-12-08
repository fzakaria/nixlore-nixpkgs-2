From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Wed, 08 Dec 2021 01:50:45 +0000
Message-ID: <137260.rc764490671@nixpkgs.nixlore.dev>
In-Reply-To: <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev> <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#discussion_r764490671
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -0,0 +1,247 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  name = "maddy";
> +  cfg = config.services.maddy;
> +  defaultConfig = ''

This is a large block of configuration. Is this your preference, recommendation from upstream, etc...? Can you please leave a comment explaining where/why/how this comes from?
