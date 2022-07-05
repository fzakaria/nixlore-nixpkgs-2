From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-development: init at {0.0.202,0.0.8759}
Date: Tue, 05 Jul 2022 18:08:47 +0000
Message-ID: <179212.rc914063522@nixpkgs.nixlore.dev>
In-Reply-To: <179212.patch.204ab891a534@nixpkgs.nixlore.dev>
References: <179212@nixpkgs.nixlore.dev> <179212.patch.204ab891a534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179212#discussion_r914063522
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -82,6 +95,11 @@ let
>          binaryName = "DiscordCanary";
>          desktopName = "Discord Canary";
>        };
> +      development = rec {

Remove the extraneous `rec`.
