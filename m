From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.spacy-transformers: relax transformers constraint
Date: Mon, 30 May 2022 07:05:59 +0000
Message-ID: <175086.rc884486363@nixpkgs.nixlore.dev>
In-Reply-To: <175086.rc884482829@nixpkgs.nixlore.dev>
References: <175086@nixpkgs.nixlore.dev> <175086.rc884482829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175086#discussion_r884486363
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -10,52 +10,95 @@
> [...]
> +, sagemaker
> +, ftfy
>  , protobuf
> +, scikit-learn
> +, pillow
>  , pyyaml
> -, sacremoses
> +, torch

I will look into this. Thanks for checking.
