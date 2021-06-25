From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Fri, 25 Jun 2021 22:03:36 +0000
Message-ID: <128014.rc659059304@nixpkgs.nixlore.dev>
In-Reply-To: <128014.rc658376680@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev> <128014.rc658376680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#discussion_r659059304
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -419,6 +483,116 @@ let
>          '';
>        };
>  
> +  peerUpdateSecurity = {

I've added a comment mentioning that those settings come from `systemd-analyze security`.
