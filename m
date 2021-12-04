From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:41:15 +0000
Message-ID: <148541.rc762432946@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762430948@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762430948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762432946
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +        group = "asf";
> +        description = "Archis-Steam-Farm service user";
> +      };
> +      groups.asf = { };
> +    };
> +
> +    systemd.services = {
> +      asf = {

I have no idea how to use that with nixos, and I haven't seen any other services do that 😅 . I also don't really understand the need for several ASF services running at the same time, since one can already run an infinite amount of bots.
