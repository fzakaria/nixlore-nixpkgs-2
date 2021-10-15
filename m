From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 15 Oct 2021 03:23:58 +0000
Message-ID: <133984.rc729497666@nixpkgs.nixlore.dev>
In-Reply-To: <133984.r730156787@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.r730156787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r729497666
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -25,202 +26,261 @@ in {
> [...]
> -      openFirewall = mkOption {
> -        type = types.bool;
> -        default = false;
> -        description = ''
> -          Whether to open ports in the firewall for the server.
> -        '';
> -      };
> +      servers = mkOption {

The Redis refactor should go into its own PR as this will impact other modules and users.
