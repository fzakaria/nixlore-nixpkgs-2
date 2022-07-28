From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add defaultPort and defaultSSLPort options
Date: Thu, 28 Jul 2022 21:45:44 +0000
Message-ID: <183492.rc932704839@nixpkgs.nixlore.dev>
In-Reply-To: <183492.patch.0232edc0a4ea@nixpkgs.nixlore.dev>
References: <183492@nixpkgs.nixlore.dev> <183492.patch.0232edc0a4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183492#discussion_r932704839
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -446,6 +446,24 @@ in
> [...]
> +          Default SSL port for the server
> +        ";
> +      };
> +
> +      defaultPort = mkOption {
> +        type = types.port;
> +        default = 80;
> +        example = literalExpression ''80'';

It's nice to make the example different from the default

```suggestion
        example = literalExpression "8080";
```
