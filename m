From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Wed, 26 May 2021 20:21:10 +0000
Message-ID: <123432.rc640093783@nixpkgs.nixlore.dev>
In-Reply-To: <123432@nixpkgs.nixlore.dev>
References: <123432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123432#discussion_r640093783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,95 @@
> [...]
> +            default = null;
> +            description = ''
> +              Tunnel ID
> +            '';
> +            example = "00000000-0000-0000-0000-000000000000";
> +          };
> +
> +          credentialsFile = mkOption {

I am not sure if this adds the file to store which would make it publicly readable.
