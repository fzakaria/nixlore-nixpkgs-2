From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:46:20 +0000
Message-ID: <244941.rc1272738266@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272688644@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272688644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272738266
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> 
>      environmentFile = mkOption {
> -      type = with types; nullOr path;
> +      type = types.nullOr types.path;
>        default = null;
> -      example = "/var/lib/hedgedoc/hedgedoc.env";
> -      description = lib.mdDoc ''
> +      example = "/etc/hedgedoc/hedgedoc.env";

Makes sense!
