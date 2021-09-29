From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pict-rs: add module + package fixes
Date: Wed, 29 Sep 2021 13:58:27 +0000
Message-ID: <139868.rc718544190@nixpkgs.nixlore.dev>
In-Reply-To: <139868.rc718466355@nixpkgs.nixlore.dev>
References: <139868@nixpkgs.nixlore.dev> <139868.rc718466355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139868#discussion_r718544190
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pict-rs.nix b/nixos/modules/services/web-apps/pict-rs.nix
> @@ -0,0 +1,45 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.pict-rs;
> +in
> +{
> +  options.services.pict-rs = {
> +    enable = mkEnableOption "pict-rs server";
> +    imageDirectory = mkOption {

happy to change this. I have to say I was looking for a good name. I'm going to go for dataDir since it's a bit more expressive.
