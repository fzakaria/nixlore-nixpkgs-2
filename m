From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cloudflared: init
Date: Sat, 16 Oct 2021 11:44:20 +0000
Message-ID: <141330.rc730252299@nixpkgs.nixlore.dev>
In-Reply-To: <141330.patch.c93cb35be166@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev> <141330.patch.c93cb35be166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330#discussion_r730252299
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,58 @@
> [...]
> +      enable = mkEnableOption "cloudflared";
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.cloudflared;
> +        description = "The cloudflared package to use";
> +        example = literalExpression ''pkgs.cloudflared'';
> +      };
> +      config = mkOption {

We generally call this `settings`.
