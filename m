From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 14:10:48 +0000
Message-ID: <250792.rc1345865586@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1335139386@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1335139386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345865586
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +  meta.maintainers = with maintainers; [ ckie ];
> +
> +  options.services.rkvm = {
> +    enable = mkOption {
> +      default = cfg.server.enable || cfg.client.enable;
> +      defaultText = literalExpression "cfg.server.enable || cfg.client.enable";
> +      type = types.bool;
> +      description = lib.mdDoc ''

thanks!
