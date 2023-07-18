From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.detectron2: cleanup
Date: Tue, 18 Jul 2023 02:29:47 +0000
Message-ID: <243873.rc1266107409@nixpkgs.nixlore.dev>
In-Reply-To: <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
References: <243873@nixpkgs.nixlore.dev> <243873.patch.c58a147c50f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243873#discussion_r1266107409
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -79,14 +86,72 @@ buildPythonPackage {
> [...]
> +    "tests/modeling/test_rpn.py"
> +    "tests/structures/test_instances.py"
> +    # hangs for some reason
> +    "tests/modeling/test_model_e2e.py"
> +  ];
> +
> +  disabledTests = [
> +    # failes for some reason

```suggestion
    # fails for some reason
```
sorry for my typo.
