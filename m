From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Sun, 05 Nov 2023 16:23:45 +0000
Message-ID: <255023.rc1382604985@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1382407459@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1382407459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1382604985
X-GitHub-Login: phaer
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

Is this intended to be a descriptive statement? Because I think it's true but I don't see how it hurts.
