From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mx-puppet-discord: add module
Date: Sat, 10 Jul 2021 03:22:44 +0000
Message-ID: <129749.rc667282165@nixpkgs.nixlore.dev>
In-Reply-To: <129749.patch.040129fa318a@nixpkgs.nixlore.dev>
References: <129749@nixpkgs.nixlore.dev> <129749.patch.040129fa318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129749#discussion_r667282165
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mx-puppet-discord.nix b/nixos/modules/services/misc/mx-puppet-discord.nix
> @@ -0,0 +1,122 @@
> [...]
> +  settingsFile = settingsFormat.generate "mx-puppet-discord-config.json" cfg.settings;
> +
> +in {
> +  options = {
> +    services.mx-puppet-discord = {
> +      enable = mkEnableOption ''
> +        mx-puppet-discord is a discord puppeting bridge for matrix.
> +        It handles bridging private and group DMs, as well as Guilds (servers).

Trailing period not required. Already provided by `mkEnableOption`.
