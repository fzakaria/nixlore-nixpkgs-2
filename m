From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: update to 1.21.0, rename from bitwarden_rs
Date: Wed, 09 Jun 2021 08:46:26 +0000
Message-ID: <126187.rc648098076@nixpkgs.nixlore.dev>
In-Reply-To: <126187.rc647872212@nixpkgs.nixlore.dev>
References: <126187@nixpkgs.nixlore.dev> <126187.rc647872212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126187#discussion_r648098076
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -106,20 +110,20 @@ in {
> [...]
>        inherit group;
>        isSystemUser = true;
>      };
> -    users.groups.bitwarden_rs = { };
> +    users.groups.vaultwarden = { };
>  
> -    systemd.services.bitwarden_rs = {
> +    systemd.services.vaultwarden = {

Thanks, added!
