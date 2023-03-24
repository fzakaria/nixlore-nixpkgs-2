From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchinfo: init at 1.6.2
Date: Fri, 24 Mar 2023 13:26:58 +0000
Message-ID: <153318.rc1147578250@nixpkgs.nixlore.dev>
In-Reply-To: <153318.rc1146649611@nixpkgs.nixlore.dev>
References: <153318@nixpkgs.nixlore.dev> <153318.rc1146649611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153318#discussion_r1147578250
X-GitHub-Login: SuperSandro2000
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

Probably, or both. Please create a PR.
