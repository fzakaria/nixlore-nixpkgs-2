From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Wed, 29 Dec 2021 19:29:55 +0000
Message-ID: <148541.rc776467105@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.7d1d2fe2f8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r776467105
X-GitHub-Login: SuperSandro2000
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

That fails to eval.

https://github.com/NixOS/nixpkgs/runs/4647348289?check_suite_focus=true#step:4:149
