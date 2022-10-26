From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.lifelines: init at 0.27.4
Date: Wed, 26 Oct 2022 18:10:42 +0000
Message-ID: <193990.rc1006025838@nixpkgs.nixlore.dev>
In-Reply-To: <193990.patch.30ed80066d9e@nixpkgs.nixlore.dev>
References: <193990@nixpkgs.nixlore.dev> <193990.patch.30ed80066d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193990#discussion_r1006025838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    scipy
> +    wrapt
> +    typing-extensions
> +  ];
> +
> +  meta = {
> +    homepage = "https://matthewwardrop.github.io/formulaic/";
> +    description = "A high-performance implementation of Wilkinson formulas for Python";

```suggestion
    description = "High-performance implementation of Wilkinson formulas";
```
