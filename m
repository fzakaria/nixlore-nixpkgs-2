From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytorch-metric-learning: 1.5.0 -> 1.5.1
Date: Thu, 11 Aug 2022 09:18:05 +0000
Message-ID: <183479.rc943271801@nixpkgs.nixlore.dev>
In-Reply-To: <183479.patch.ffc3bce426a1@nixpkgs.nixlore.dev>
References: <183479@nixpkgs.nixlore.dev> <183479.patch.ffc3bce426a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183479#discussion_r943271801
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-metric-learning/default.nix b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
> @@ -8,19 +8,20 @@
>  , pytorch
>  , torchvision
>  , tqdm
> +, faiss

I don't think we have `faiss` in nixpkgs.
