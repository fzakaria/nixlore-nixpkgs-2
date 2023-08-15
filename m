From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 15:20:44 +0000
Message-ID: <249297.rc1294762763@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.c746d37b5dff@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.c746d37b5dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294762763
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "vgTf1HiD/R/1m24zq/vB+Dt2KzacfwePrfe1q0jB0qk=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    future
> +    pycryptodome
> +    six
> +  ];

```suggestion
  ];
  
  # there is no tests
  doCheck = false;
```
