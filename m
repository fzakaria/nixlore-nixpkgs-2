From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-discord: init at unstable-2022-11-04
Date: Thu, 10 Nov 2022 23:22:38 +0000
Message-ID: <200462.rc1019698120@nixpkgs.nixlore.dev>
In-Reply-To: <200462.patch.1a307c381f4f@nixpkgs.nixlore.dev>
References: <200462@nixpkgs.nixlore.dev> <200462.patch.1a307c381f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200462#discussion_r1019698120
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,130 @@
> [...]
> +let
> +  dataDir = "/var/lib/mautrix-discord";
> +  registrationFile = "${dataDir}/discord-registration.yaml";
> +  cfg = config.services.mautrix-discord;
> +  settingsFormat = pkgs.formats.yaml {};
> +  settingsFile = settingsFormat.generate "mautrix-discord-config.yaml" cfg.settings;
> +  runtimeSettingsFile = "${dataDir}/config.yaml";
> +

```suggestion
```
