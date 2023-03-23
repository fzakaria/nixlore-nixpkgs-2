From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchinfo: init at 1.6.2
Date: Thu, 23 Mar 2023 18:26:38 +0000
Message-ID: <153318.rc1146649611@nixpkgs.nixlore.dev>
In-Reply-To: <153318.patch.432c6278446e@nixpkgs.nixlore.dev>
References: <153318@nixpkgs.nixlore.dev> <153318.patch.432c6278446e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153318#discussion_r1146649611
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchinfo/default.nix b/pkgs/development/python-modules/torchinfo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  disabledTests = [
> +    # Skip as it downloads pretrained weights (require network access)
> +    "test_eval_order_doesnt_matter"
> +  ];
> +
> +  pythonImportsCheck = [ "torchvision" ];

Sanity check, should I replace this with `"torchinfo"`? Came up in another PR
