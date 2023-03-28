From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Tue, 28 Mar 2023 04:45:44 +0000
Message-ID: <207248.rc1150020744@nixpkgs.nixlore.dev>
In-Reply-To: <207248.rc1149872427@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev> <207248.rc1149872427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#discussion_r1150020744
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -188,9 +188,9 @@ with lib;
>        type = types.bool;
>        default = true;
>        description = lib.mdDoc ''
> -        Whether to enable HTTP 2.
> +        Whether to enable HTTP/2 protocol.

Fixed.
