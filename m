From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Sun, 23 Oct 2022 23:20:14 +0000
Message-ID: <197445.rc1002788747@nixpkgs.nixlore.dev>
In-Reply-To: <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1002788747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rpki-client.nix b/nixos/modules/services/networking/rpki-client.nix
> @@ -0,0 +1,108 @@
> [...]
> +        type = types.package;
> +        default = pkgs.rpki-client;
> +        defaultText = literalExpression "pkgs.rpki-client";
> +      };
> +
> +      accept-arin-rpa = mkOption {
> +        description = (lib.mdDoc "Accept the ARIN RPA and download the ARIN TAL");
> +	type = types.bool;

```suggestion
        type = types.bool;
```
Please replace all tabs indentenations with spaces.
