From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Sun, 24 Sep 2023 07:43:41 +0000
Message-ID: <250792.rc1335139386@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1335139386
X-GitHub-Login: jian-lin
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

for consistency's sake
```suggestion
      description = mdDoc ''
```
