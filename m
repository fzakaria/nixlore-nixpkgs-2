From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Wed, 05 Jul 2023 17:03:04 +0000
Message-ID: <241537.rc1253396547@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1253396547
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +      desktopName = "Orange Data Mining";
> +      genericName = "Data Mining Suite";
> +      comment = "Explore, analyze, and visualize your data";
> +      icon = "orange-canvas";
> +      mimeTypes = [ "application/x-extension-ows" ];
> +      categories = [ "Science" "Education" "ArtificialIntelligence" "DataVisualization" "NumericalAnalysis" "Qt" ];
> +      keywords = [ "Machine Learning" "Scientific Visualization" "Statistical Analysis" ];
> +    })

Instead of replicating the file here can't you just copy it to the output?
