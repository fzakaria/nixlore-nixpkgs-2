From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.shap: 0.41.0 -> 0.42.0; fix build
Date: Tue, 11 Jul 2023 15:26:35 +0000
Message-ID: <242776.rc1259907241@nixpkgs.nixlore.dev>
In-Reply-To: <242776.patch.c4618e062299@nixpkgs.nixlore.dev>
References: <242776@nixpkgs.nixlore.dev> <242776.patch.c4618e062299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242776#discussion_r1259907241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
> @@ -81,55 +98,41 @@ buildPythonPackage rec {
> [...]
>      catboost
> +    lightgbm
> +    opencv4
>      pyspark
>      sentencepiece
> +    #torch # we already skip all its tests due to slowness, adding it does nothing
> +    transformers
> +    #xgboost # numerically unstable? xgboost tests randomly fails pending on nixpkgs revision

Is that marked broken?
