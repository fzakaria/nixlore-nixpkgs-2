From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 29 Dec 2021 00:03:29 +0000
Message-ID: <133984.rc776108255@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc729497666@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc729497666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r776108255
X-GitHub-Login: ju1m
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

AFAICS this PR is no longer touching `nixos/modules/services/databases/redis.nix`
