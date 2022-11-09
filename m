From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytorch-lightning: 1.6.5 -> 1.8.0
Date: Wed, 09 Nov 2022 21:34:04 +0000
Message-ID: <198943.rc1018434926@nixpkgs.nixlore.dev>
In-Reply-To: <198943.patch.e7f3f75df2aa@nixpkgs.nixlore.dev>
References: <198943@nixpkgs.nixlore.dev> <198943.patch.e7f3f75df2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198943#discussion_r1018434926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
> @@ -1,39 +1,28 @@
> [...]
> -    tensorboard
> +    lightning-lite
> +    lightning-utilities
>      torchmetrics
> -    tqdm
>    ];
>  
>    checkInputs = [ pytestCheckHook ];

The test situation did not improve?

Also nixpkgs
