From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Tue, 08 Feb 2022 11:07:55 +0000
Message-ID: <158586.rc801514743@nixpkgs.nixlore.dev>
In-Reply-To: <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.patch.0a1c8aef2531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r801514743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -0,0 +1,396 @@
> [...]
> +        default = user;
> +        defaultText = literalExpression "user";
> +        description = "Database username.";
> +      };
> +      passwordFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        example = "/run/keys/snipe-it-dbpassword";

```suggestion
        example = "/run/keys/snipe-it/dbpassword";
```
