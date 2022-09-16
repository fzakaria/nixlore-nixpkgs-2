From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Add language support
Date: Fri, 16 Sep 2022 09:14:29 +0000
Message-ID: <191079.rc972818402@nixpkgs.nixlore.dev>
In-Reply-To: <191079.patch.4ac641abc5aa@nixpkgs.nixlore.dev>
References: <191079@nixpkgs.nixlore.dev> <191079.patch.4ac641abc5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191079#discussion_r972818402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -154,6 +158,40 @@ let
> [...]
> +          '';
> +          example = literalExpression ''
> +            let
> +              # Let's package the German language.
> +              # For other languages try to replace language and country code in
> +              # the download URL with your desired one. Reference
> +              # https://translate.wordpress.org for available translations and
> +              # codes.

```suggestion
              # Let's package the German language.
              # For other languages try to replace language and country code in the download URL with your desired one.
              # Reference https://translate.wordpress.org for available translations and codes.
```
