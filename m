From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morewaita-icon-theme: init at 42.3
Date: Thu, 02 Feb 2023 09:50:44 +0000
Message-ID: <214057.rc1094281911@nixpkgs.nixlore.dev>
In-Reply-To: <214057@nixpkgs.nixlore.dev>
References: <214057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214057#discussion_r1094281911
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/morewaita-icon-theme/default.nix b/pkgs/data/icons/morewaita-icon-theme/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [
> +    gtk3
> +    xdg-utils
> +  ];
> +
> +  installPhase = ''
> +    install -d $out/share/icons/MoreWaita
> +    rm -rf ./.git


```suggestion
```
It is not necessary to do this，`.git` will not install to $out
