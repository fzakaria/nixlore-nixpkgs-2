From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord{,-ptb,-canary}: add derivations for {x86_64,aarch64}-darwin
Date: Sat, 15 Jan 2022 00:57:51 +0000
Message-ID: <155020.rc785246170@nixpkgs.nixlore.dev>
In-Reply-To: <155020.patch.8a6cde914308@nixpkgs.nixlore.dev>
References: <155020@nixpkgs.nixlore.dev> <155020.patch.8a6cde914308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155020#discussion_r785246170
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -1,35 +1,89 @@
> [...]
> +        url =
> +          "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
> +        sha256 = "sha256-GwYUoPBbx9lSaRP1JwzI0UE9gEU+rV4a9BNPVSxHki0=";
> +      };
> +      canary = fetchurl {
> +        url =
> +          "https://dl-canary.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
> +        sha256 = lib.fakeSha256;

and this as well
