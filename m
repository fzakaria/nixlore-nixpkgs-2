From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Wed, 18 Jan 2023 11:23:37 +0000
Message-ID: <205364.rc1073411848@nixpkgs.nixlore.dev>
In-Reply-To: <205364.patch.a46dffd91284@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.patch.a46dffd91284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1073411848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -2,67 +2,71 @@
> [...]
> +    gnome-themes-extra
> +    (python3.withPackages (ps: [ ps.catppuccin ]))
> +  ];
>  
>    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
>  
> +  postUnpack = ''
> +    rmdir source/colloid || true

```suggestion
    rm -rf source/colloid
```
