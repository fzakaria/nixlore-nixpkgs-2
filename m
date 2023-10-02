From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataprep-ml: init at 0.0.18
Date: Mon, 02 Oct 2023 06:26:43 +0000
Message-ID: <257079.rc1342313098@nixpkgs.nixlore.dev>
In-Reply-To: <257079.patch.283ab0a6394e@nixpkgs.nixlore.dev>
References: <257079@nixpkgs.nixlore.dev> <257079.patch.283ab0a6394e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257079#discussion_r1342313098
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataprep-ml/default.nix b/pkgs/development/python-modules/dataprep-ml/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "dataprep_ml.imputers"
> +    "dataprep_ml.insights"
> +    "dataprep_ml.recommenders"
> +    "dataprep_ml.splitters"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Data utilities for Machine Learning pipelines.";

```suggestion
    description = "Data utilities for Machine Learning pipelines";
```
