From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: add module package option
Date: Fri, 31 Dec 2021 09:04:32 +0000
Message-ID: <152140.rc776960000@nixpkgs.nixlore.dev>
In-Reply-To: <152140.patch.9268da6b0406@nixpkgs.nixlore.dev>
References: <152140@nixpkgs.nixlore.dev> <152140.patch.9268da6b0406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152140#discussion_r776960000
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -253,6 +253,15 @@ in
>          '';
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.i2pd;
> +        defaultText = "pkgs.i2pd";

```suggestion
        defaultText = literalExpression "pkgs.i2pd";
```
