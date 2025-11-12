From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Wed, 12 Nov 2025 19:36:20 +0000
Message-ID: <209181.rc2519551477@nixpkgs.nixlore.dev>
In-Reply-To: <209181.rc2410243903@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.rc2410243903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2519551477
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
> @@ -0,0 +1,141 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.fishnet = {
> +      description = "Fishnet client";
> +
> +      serviceConfig =
> +        let
> +          stateDirectory = "fishnet";
> +        in

I kept the variable to not repeat myself.
