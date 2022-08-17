From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 13:45:37 +0000
Message-ID: <186834.rc947954930@nixpkgs.nixlore.dev>
In-Reply-To: <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev> <186834.patch.45e6c607d6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#discussion_r947954930
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -12,30 +12,46 @@ let
> [...]
> +    version = "495.46";
> +    sha256_64bit = "2Dt30X2gxUZnqlsT1uqVpcUTBCV7Hs8vjUo7WuMcYvU=";
> +    settingsSha256 = "vbcZYn+UBBGwjfrJ6SyXt3+JLBeNcXK4h8mjj7qxZPk=";
> +    persistencedSha256 = "ieYqkVxe26cLw1LUgBsFSSowAyfZkTcItIzQCestCXI=";
> +  });
> +
> +  # "Latest Beta"
> +  # 'beta' maturity

```suggestion
```
This comment is not necessary because it is obvious.
