From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-development: init at {0.0.202,0.0.8759}
Date: Tue, 05 Jul 2022 18:11:18 +0000
Message-ID: <179212.rc914066074@nixpkgs.nixlore.dev>
In-Reply-To: <179212.patch.204ab891a534@nixpkgs.nixlore.dev>
References: <179212@nixpkgs.nixlore.dev> <179212.patch.204ab891a534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179212#discussion_r914066074
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -44,6 +52,11 @@ let
> [...]
> +      development = fetchurl {
> +        url =
> +          "https://dl-development.discordapp.net/apps/osx/${version}/DiscordDevelopment.dmg";
> +        sha256 = "sha256-F/OR0l1Rh/YQaR5V/kmSLNQPwvFeWj/NfgY8fUYg9fA=";
> +      };
>      };
>      # Only PTB bundles a MachO Universal binary with ARM support.
>      aarch64-darwin = { ptb = darwin-ptb; };

Development supports aarch64-darwin, do you mind adding it? See the changes in #179379 for an example of how this should be done (since the DMG contains a Universal Binary).
