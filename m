From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odoo15: init at 15.0-20230720
Date: Sat, 26 Aug 2023 15:14:09 +0000
Message-ID: <251413.rc1306470470@nixpkgs.nixlore.dev>
In-Reply-To: <251413.patch.4eee509d25d5@nixpkgs.nixlore.dev>
References: <251413@nixpkgs.nixlore.dev> <251413.patch.4eee509d25d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251413#discussion_r1306470470
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6091,6 +6091,7 @@ with pkgs;
>    };
>  
>    odoo = callPackage ../applications/finance/odoo { };
> +  odoo15 = callPackage ../applications/finance/odoo/odoo15.nix { };

```suggestion
  odoo15 = callPackage ../applications/finance/odoo/odoo15.nix { package = odoo15; };
```
