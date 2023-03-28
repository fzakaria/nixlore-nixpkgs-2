From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Tue, 28 Mar 2023 20:19:41 +0000
Message-ID: <223085.rc1151111630@nixpkgs.nixlore.dev>
In-Reply-To: <223085.rc1150579659@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.rc1150579659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1151111630
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -240,14 +253,6 @@ let
>  
>        server_tokens ${if cfg.serverTokens then "on" else "off"};
>  
> -      ${optionalString cfg.proxyCache.enable ''

There is no reason.
Lowered below.
