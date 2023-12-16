From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Multiqc : init at 1.15
Date: Sat, 16 Dec 2023 13:39:50 +0000
Message-ID: <249329.rc1428812733@nixpkgs.nixlore.dev>
In-Reply-To: <249329.r1785179567@nixpkgs.nixlore.dev>
References: <249329@nixpkgs.nixlore.dev> <249329.r1785179567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249329#discussion_r1428812733
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/multiqc/default.nix b/pkgs/applications/science/biology/multiqc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "create a single report with interactive plots for multiple bioinformatics analyses across many samples.";
> +    homepage = "https://multiqc.info/";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ apraga ];
> +  };

Please consider also setting a `meta.mainProgram` so the package can be invoked using `nix run`
