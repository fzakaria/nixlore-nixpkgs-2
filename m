From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 05 Jan 2023 22:06:27 +0000
Message-ID: <179752.rc1062936532@nixpkgs.nixlore.dev>
In-Reply-To: <179752.patch.842704c7cf14@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.patch.842704c7cf14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1062936532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "LabPlot is a FREE, open source and cross-platform Data Visualization and Analysis software accessible to everyone";
> +    homepage = "https://labplot.kde.org";
> +    license = []; # ?? is it multi licenced?
> +    maintainers = with maintainers; [ hqurve ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
