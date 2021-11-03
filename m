From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odoo: init at 15.0.20211029
Date: Wed, 03 Nov 2021 11:32:44 +0000
Message-ID: <144172.rc741849665@nixpkgs.nixlore.dev>
In-Reply-To: <144172.rc741836711@nixpkgs.nixlore.dev>
References: <144172@nixpkgs.nixlore.dev> <144172.rc741836711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144172#discussion_r741849665
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
> @@ -0,0 +1,122 @@
> [...]
> +        description = "Odoo addons";
> +      };
> +
> +      settings = mkOption {
> +        type = format.type;
> +        default = {};
> +        description = ''
> +          Odoo configuration settings. For more details see https://www.odoo.com/documentation/15.0/administration/install/deploy.html

```suggestion
          Odoo configuration settings. For more details see <link xlink:href="https://www.odoo.com/documentation/15.0/administration/install/deploy.html"/>
```
Makes nice clicky in the manual and search.nixos.org :heart:
