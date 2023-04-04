From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Tue, 04 Apr 2023 15:04:19 +0000
Message-ID: <224654.rc1157395850@nixpkgs.nixlore.dev>
In-Reply-To: <224654.rc1157291880@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev> <224654.rc1157291880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#discussion_r1157395850
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -313,6 +313,28 @@ with lib;
>        '';
>      };
>  
> +    accessLog = mkOption {

Fixed.
