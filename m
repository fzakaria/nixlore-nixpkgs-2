From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Fri, 18 Aug 2023 15:40:43 +0000
Message-ID: <244532.rc1298598354@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.9a4c9773cf3c@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.9a4c9773cf3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1298598354
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-GrYAhTWABBvU6rGoHi00jBa7ryjCNgzO/hQBTdSW9cg=";
> +  };
> +
> +  pythonImportsCheck = [ "qpsolvers" ];
> +
> +  nativeBuildInputs = [ unittestCheckHook ];
> +

```suggestion
```
