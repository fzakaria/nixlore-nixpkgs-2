From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Thu, 25 Nov 2021 13:46:48 +0000
Message-ID: <147305.rc756904357@nixpkgs.nixlore.dev>
In-Reply-To: <147305.rc756541161@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.rc756541161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r756904357
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -171,34 +171,24 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    systemd.packages = [ cfg.package ];

Sounds amazing!
