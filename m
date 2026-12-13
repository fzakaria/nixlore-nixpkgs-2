From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quictls: remove; nginx/angie: remove quic flavors; haproxy: migrate to openssl
Date: Sun, 13 Dec 2026 23:00:31 +0000
Message-ID: <464333.rc4906724831@nixpkgs.nixlore.dev>
In-Reply-To: <464333.rc3584451126@nixpkgs.nixlore.dev>
References: <464333@nixpkgs.nixlore.dev> <464333.rc3584451126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464333#discussion_r4906724831
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -205,9 +205,9 @@ let
>              ${optionalString (cfg.sslDhparam != null) "ssl_dhparam ${cfg.sslDhparam};"}
>  
>              ${optionalString cfg.recommendedTlsSettings ''
> -              # Keep in sync with https://ssl-config.mozilla.org/#server=nginx&config=intermediate
> +              # Consider https://ssl-config.mozilla.org/#server=nginx&config=intermediate as the lower bound

Resolved in 759c9959f64d86945e91e851f0996b18cee2ac54
