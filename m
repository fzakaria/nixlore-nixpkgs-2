From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Sat, 04 Nov 2023 14:39:05 +0000
Message-ID: <255023.rc1382407459@nixpkgs.nixlore.dev>
In-Reply-To: <255023.patch.1f915de20803@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.patch.1f915de20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1382407459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
> @@ -0,0 +1,173 @@
> [...]
> +      example = "tailnet012345.ts.net";
> +      description = lib.mdDoc ''
> +        If you want to prevent node sharing from allowing users to access services
> +        across tailnets, declare your expected tailnets domain here.
> +      '';
> +    };
> +
> +    socketPath = mkOption {

This is probably limited to /run/ by systemd.
