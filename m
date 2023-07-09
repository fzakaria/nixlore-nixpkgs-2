From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:24:18 +0000
Message-ID: <241537.rc1257390056@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.da0c5289ccef@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.da0c5289ccef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257390056
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "orangewidget/tests/test_widget.py"
> +  ];
> +
> +
> +  meta = {
> +    description = "Implementation of the base OWBaseWidget class and utilities for use in Orange Canvas workflows";
> +    homepage = "https://github.com/biolab/orange-widget-base";
> +    license = [ lib.licenses.gpl3 ];

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/biolab/orange-widget-base/blob/ebc5230289b3b6e27b0887dfe77439276f269cc4/setup.py#L44
