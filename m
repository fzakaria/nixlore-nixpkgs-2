From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: fix locale errors and update
Date: Mon, 01 Aug 2022 09:44:26 +0000
Message-ID: <184061.rc934340825@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061#discussion_r934340825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
> @@ -16,5 +16,11 @@ in
> [...]
>      libsForQt5.full
> +    # Get list of locales
> +    glibcLocales
>    ];
> +
> +  # Support choosing from any locale
> +  i18n.supportedLocales = [ "all" ];
> +

```suggestion
```
