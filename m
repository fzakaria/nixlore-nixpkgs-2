From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Fri, 02 Sep 2022 13:57:55 +0000
Message-ID: <188949.rc961709306@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc961693817@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc961693817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r961709306
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk/default.nix b/nixos/modules/services/mail/listmonk/default.nix
> @@ -0,0 +1,181 @@
> [...]
> +  config = mkIf cfg.enable (mkMerge [
> +    {
> +      services.listmonk.settings."app".address = mkDefault "localhost:9000";
> +
> +      # Default parameters from https://github.com/knadh/listmonk/blob/master/config.toml.sample
> +      services.listmonk.settings."db".max_open = mkDefault 25;
> +      services.listmonk.settings."db".max_idle = mkDefault 25;
> +      services.listmonk.settings."db".max_lifetime = mkDefault "300s";

Yeah, I knew, I just forgot do it, thanks!
