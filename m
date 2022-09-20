From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Tue, 20 Sep 2022 19:21:34 +0000
Message-ID: <179752.rc975732650@nixpkgs.nixlore.dev>
In-Reply-To: <179752.rc911444802@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.rc911444802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r975732650
X-GitHub-Login: ttuegel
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

Yes, we should list all the relevant licenses here.
