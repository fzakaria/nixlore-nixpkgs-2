From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrct2: Add OpenRCT2 service module
Date: Mon, 19 Aug 2024 20:40:48 +0000
Message-ID: <225867.rc1722325363@nixpkgs.nixlore.dev>
In-Reply-To: <225867.patch.3c294406012a@nixpkgs.nixlore.dev>
References: <225867@nixpkgs.nixlore.dev> <225867.patch.3c294406012a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225867#discussion_r1722325363
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/openrct2.nix b/nixos/modules/services/games/openrct2.nix
> @@ -0,0 +1,288 @@
> [...]
> +      default = pkgs.openrct2;
> +      defaultText = literalExpression "pkgs.openrct2";
> +      description = mdDoc ''OpenRCT2 package to use.'';
> +    };
> +
> +    dataDirRoot = mkOption {
> +      type = types.path;
> +      default = "/srv/openrct2";

The conventional path would be
```suggestion
      default = "/var/lib/openrct2";
```
