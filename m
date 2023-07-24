From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 22:34:01 +0000
Message-ID: <244941.rc1272824473@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272686971@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272686971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272824473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> +
> +          # Declared because we change the default to false.
> +          allowGravatar = mkOption {
> +            type = types.bool;
> +            default = false;
> +            example = true;
> +            description = mdDoc ''
> +              Whether to enable [Libravatar](https://wiki.libravatar.org/) as

If we are doing freeform, we should keep the upstream setting name but we can expand the description and copy more from upstream to make things clearer
