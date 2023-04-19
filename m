From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.matplotx: init at 0.3.10
Date: Wed, 19 Apr 2023 15:38:09 +0000
Message-ID: <227075.rc1171526437@nixpkgs.nixlore.dev>
In-Reply-To: <227075.patch.40585aa568e7@nixpkgs.nixlore.dev>
References: <227075@nixpkgs.nixlore.dev> <227075.patch.40585aa568e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227075#discussion_r1171526437
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotx/default.nix b/pkgs/development/python-modules/matplotx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    scipy
> +  ];
> +
> +  pythonImportsCheck = [ "matplotx" ];
> +
> +  meta = {
> +    homepage = "https://github.com/nschloe/matplotx";
> +    description = "More styles and useful extensions for Matplotlib";

```suggestion
    description = "More styles and useful extensions for Matplotlib";
    changelog = "https://github.com/nschloe/matplotx/releases/tag/v${version}"
```
It is better to add a changelog to the meta.
