From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Wed, 08 Dec 2021 01:15:36 +0000
Message-ID: <148541.rc764478403@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762493683@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762493683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r764478403
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,203 @@
> [...]
> +          enable = mkEnableOption
> +            "Wheter to start the web-ui. This is the preffered way of configuring things such as the steam guard token";
> +
> +          package = mkOption {
> +            type = types.package;
> +            default = pkgs.ASF-ui;
> +            description =
> +              "Web ui package to use. Contents must be in $out/lib/dist.";

I'll just leave away the $out part:

> Contents must be in lib/dist

should be clear enough.
