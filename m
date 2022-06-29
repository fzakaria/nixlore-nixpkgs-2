From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Wed, 29 Jun 2022 02:22:56 +0000
Message-ID: <179425.rc909140719@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc908563163@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc908563163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r909140719
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,44 @@
> [...]
> +let cfg = config.services.phylactery;
> +in {
> +  options.services.phylactery = {
> +    enable = mkEnableOption "Whether to enable Phylactery server.";
> +
> +    host = mkOption {
> +      type = types.str;
> +      default = "";

Applied!
