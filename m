From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Thu, 27 May 2021 13:07:31 +0000
Message-ID: <123432.rc640605697@nixpkgs.nixlore.dev>
In-Reply-To: <123432.r670158197@nixpkgs.nixlore.dev>
References: <123432@nixpkgs.nixlore.dev> <123432.r670158197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123432#discussion_r640605697
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,95 @@
> [...]
> +  options.services.cloudflared = {
> +    enable = mkEnableOption "Cloudflared Argo Tunnel client daemon";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.cloudflared;
> +      defaultText = "pkgs.cloudflared";
> +      description = "The package to use for Cloudflared";

`description` values should end with a period, except for `mkEnableOption`.
