From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:20:55 +0000
Message-ID: <148541.rc762431225@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762431225
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +    config = mkOption {
> +      type = types.attrs;
> +      description = ''
> +        The ASF.json file, all the options are documented here: https://github.com/JustArchiNET/ArchiSteamFarm/wiki/Configuration#global-config.
> +        Do note that AutoRestart is automatically set to false, since nix takes care of updating everything.
> +        UpdateChannel is also set to 0 for the same reason.
> +        Headless is also set to true, since there is no way to provide input via a systemd service.
> +        You should try to keep ASF up to date since upstream does not provide support for anything but hte latest version and you're exposing yourself to all kinds of issues - as is outlined here: https://github.com/JustArchiNET/ArchiSteamFarm/wiki/Configuration#updateperiod

Trailing period.
