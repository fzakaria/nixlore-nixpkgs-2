From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gemstash: init module
Date: Sat, 13 Aug 2022 14:31:52 +0000
Message-ID: <186076.rc945154742@nixpkgs.nixlore.dev>
In-Reply-To: <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
References: <186076@nixpkgs.nixlore.dev> <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186076#discussion_r945154742
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/gemstash.nix b/nixos/modules/services/development/gemstash.nix
> @@ -0,0 +1,158 @@
> [...]
> +in
> +{
> +  options.services.gemstash = {
> +    enable = mkEnableOption "gemstash service";
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "Specify the path to a gemstash configuration file";

Every `description` in a `mkOption` should end with a period.
