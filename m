From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrepl: add package option to module
Date: Sun, 10 Jul 2022 14:01:45 +0000
Message-ID: <179189.rc917400840@nixpkgs.nixlore.dev>
In-Reply-To: <179189.patch.2a69871cb80d@nixpkgs.nixlore.dev>
References: <179189@nixpkgs.nixlore.dev> <179189.patch.2a69871cb80d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179189#discussion_r917400840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/zrepl.nix b/nixos/modules/services/backup/zrepl.nix
> @@ -13,6 +13,13 @@ in
>      services.zrepl = {
>        enable = mkEnableOption "zrepl";
>  
> +      package = mkOption {
> +        type = types.package;
> +        description = "Which package to use for zrepl";
> +        default = pkgs.zrepl;
> +        defaultText = literalExpression "pkgs.zrepl";

```suggestion
        default = pkgs.zrepl;
        defaultText = literalExpression "pkgs.zrepl";
        description = "Which package to use for zrepl";
```
