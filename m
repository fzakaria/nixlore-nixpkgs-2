From: "theesm" <theesm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Tue, 27 Dec 2022 20:52:13 +0000
Message-ID: <179752.rc1057910428@nixpkgs.nixlore.dev>
In-Reply-To: <179752.rc911444802@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.rc911444802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1057910428
X-GitHub-Login: theesm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    # qtmqtt
> +    discount
> +  ];
> +
> +  meta = with lib; {
> +    description = "LabPlot is a FREE, open source and cross-platform Data Visualization and Analysis software accessible to everyone";
> +    homepage = "https://labplot.kde.org";
> +    license = []; # ?? is it multi licenced?

```
license = with licenses; [ asl20 bsd3 cc-by-30 cc0 gpl2Only gpl2Plus gpl3Only gpl3Plus lgpl3Plus mit];
```

should cover all licenses listed in the [LICENSES · master · Education / LabPlot · GitLab](https://invent.kde.org/education/labplot/-/tree/master/LICENSES) subdir of labplots upstream repository.
