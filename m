From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.fairseq: init at 0.12.3
Date: Tue, 11 Jul 2023 00:40:56 +0000
Message-ID: <242398.rc1259038912@nixpkgs.nixlore.dev>
In-Reply-To: <242398.patch.5da0087d8162@nixpkgs.nixlore.dev>
References: <242398@nixpkgs.nixlore.dev> <242398.patch.5da0087d8162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242398#discussion_r1259038912
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    scikit-learn
> +    packaging
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    # apex
> +  ];

```suggestion
  nativeCheckInputs = [
    expecttest
    hypothesis
    pytestCheckHook
  ];
```
