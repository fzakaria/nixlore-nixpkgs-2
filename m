From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Wed, 29 Dec 2021 19:32:02 +0000
Message-ID: <148541.rc776467756@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc776467105@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc776467105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r776467756
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,231 @@
> [...]
> +            description =
> +              "Web-UI package to use. Contents must be in lib/dist.";
> +          };
> +        };
> +      };
> +      default = {
> +        enable = true;
> +        package = pkgs.ArchiSteamFarm.ui;

It broke with https://github.com/NixOS/nixpkgs/pull/150587, I already notified the author.
