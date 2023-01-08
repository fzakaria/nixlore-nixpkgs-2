From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Sun, 08 Jan 2023 19:16:59 +0000
Message-ID: <179752.rc1064189839@nixpkgs.nixlore.dev>
In-Reply-To: <179752.rc911446044@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.rc911446044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1064189839
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # optional
> +  # analitza,
> +  # julia_17-bin,
> +  # libqalculate,
> +  # luajit,
> +  # python3,
> +  # R,
> +  # sage,

Currently cantor startup screen shows the following
![Screenshot from 2023-01-08 15-14-03](https://user-images.githubusercontent.com/53281855/211214496-2f97e2a2-afd1-4e76-a131-950847a536d1.png)

If I comment all of the backends out in the `buildInputs` list, I have the following
![Screenshot from 2023-01-08 15-15-23](https://user-images.githubusercontent.com/53281855/211214547-0ee6383a-d63f-426b-9c82-424b9b1f0134.png)
