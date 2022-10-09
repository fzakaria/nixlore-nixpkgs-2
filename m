From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sun, 09 Oct 2022 17:38:27 +0000
Message-ID: <192671.rc990817182@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990817182
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,106 @@
> [...]
> +    '');
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.please;
> +      defaultText = literalExpression "pkgs.please";
> +      description = mdDoc ''
> +        Which package to use for {command}`please`;

Nit:

```suggestion
        Which package to use for {command}`please`.
```
