From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cloudflared: init
Date: Sat, 12 Feb 2022 23:44:48 +0000
Message-ID: <141330.rc805216884@nixpkgs.nixlore.dev>
In-Reply-To: <141330.rc730252299@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev> <141330.rc730252299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330#discussion_r805216884
X-GitHub-Login: lorenzleutgeb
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

Thanks for citing the RFC. That's authoritative.
