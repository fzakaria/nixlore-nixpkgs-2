From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-one-mono: init at 1.0.0
Date: Thu, 18 May 2023 16:49:23 +0000
Message-ID: <231784.rc1198052342@nixpkgs.nixlore.dev>
In-Reply-To: <231784.patch.00a845e3ac40@nixpkgs.nixlore.dev>
References: <231784@nixpkgs.nixlore.dev> <231784.patch.00a845e3ac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231784#discussion_r1198052342
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    })
> +    (fetchurl {
> +      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
> +      sha256 = "sha256-skcETQOniKCHhfaj9RKOHxvDKmC93Aj9cudLG7K83bE=";
> +    })
> +  ];
> +
> +

```suggestion

```
