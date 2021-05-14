From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/dokuwiki: caddy support
Date: Fri, 14 May 2021 16:55:32 +0000
Message-ID: <122883.rc632666488@nixpkgs.nixlore.dev>
In-Reply-To: <122883@nixpkgs.nixlore.dev>
References: <122883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122883#discussion_r632666488
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -43,346 +49,404 @@ let
> [...]
> 
> -        locations."@dokuwiki" = {
> -          extraConfig = ''
> +        locations = {
> +          "~ /(conf/|bin/|inc/|install.php)" = {
> +            extraConfig = "deny all;";
> +          };
> +

Please remove whitespaces in order to fix checks.
```suggestion

```
