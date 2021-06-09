From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: update to 1.21.0, rename from bitwarden_rs
Date: Wed, 09 Jun 2021 10:47:51 +0000
Message-ID: <126187.rc648186126@nixpkgs.nixlore.dev>
In-Reply-To: <126187.rc647871474@nixpkgs.nixlore.dev>
References: <126187@nixpkgs.nixlore.dev> <126187.rc647871474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126187#discussion_r648186126
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -3,9 +3,9 @@
> [...]
>  
>  let
> -  cfg = config.services.bitwarden_rs;
> -  user = config.users.users.bitwarden_rs.name;
> -  group = config.users.groups.bitwarden_rs.name;
> +  cfg = config.services.vaultwarden;
> +  user = config.users.users.vaultwarden.name;
> +  group = config.users.groups.vaultwarden.name;

Also anything that depends on the paths in the final derivations, like custom units and such.
