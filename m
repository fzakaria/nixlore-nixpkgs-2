From: "afix-space" <afix-space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Thu, 21 Jan 2021 21:38:13 +0000
Message-ID: <110270.rc562213765@nixpkgs.nixlore.dev>
In-Reply-To: <110270.rc562187573@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev> <110270.rc562187573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#discussion_r562213765
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/cgit.nix b/nixos/modules/services/web-servers/nginx/cgit.nix
> @@ -0,0 +1,132 @@
> [...]
> +  };
> +in
> +{
> +  options.services.nginx.virtualHosts = mkOption {
> +    type = types.attrsOf (types.submodule ({ config, ... }:
> +      let
> +        cfg = config.cgit;
> +        pathLocationFix = if (cfg.location == "/") then  "" else cfg.location;

I will see for the test afterwards, on the other hand now that the pull request has been updated. how should I do? I keep pushing on my branch? thanks.
