From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Tue, 18 May 2021 09:56:20 +0000
Message-ID: <123433.rc634228522@nixpkgs.nixlore.dev>
In-Reply-To: <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.patch.caac437b9b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r634228522
X-GitHub-Login: legendofmiracles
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

```suggestion
          See gamemode(8) man page for available settings.
```
Is this a typo?
