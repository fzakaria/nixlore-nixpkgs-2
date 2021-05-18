From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Tue, 18 May 2021 10:01:32 +0000
Message-ID: <123433.rc634232309@nixpkgs.nixlore.dev>
In-Reply-To: <123433.rc634228522@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.rc634228522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r634232309
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
> @@ -0,0 +1,90 @@
> [...]
> +      };
> +
> +      settings = mkOption {
> +        type = settingsFormat.type;
> +        default = {};
> +        description = ''
> +          System-wide configuration for GameMode (/etc/gamemode.ini).
> +          See gamemoded(8) man page for available settings.

`gamemoded` is the name of the daemon. Manpage: https://github.com/FeralInteractive/gamemode/blob/master/data/gamemoded.8.in
