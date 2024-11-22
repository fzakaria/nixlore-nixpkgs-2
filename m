From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8188fu: init at 2022-06-11
Date: Fri, 22 Nov 2024 09:22:24 +0000
Message-ID: <186733.rc1853587701@nixpkgs.nixlore.dev>
In-Reply-To: <186733.patch.71b0a4b2d720@nixpkgs.nixlore.dev>
References: <186733@nixpkgs.nixlore.dev> <186733.patch.71b0a4b2d720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186733#discussion_r1853587701
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8188fu/default.nix b/pkgs/os-specific/linux/rtl8188fu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "kelebek333";
> +    repo = "rtl8188fu";
> +  } // (if stdenv.targetPlatform.isAarch32 || stdenv.targetPlatform.isAarch64 then {
> +    rev = "31448865d3a262971e571e3ee1d4d78b4438dfa8";
> +    sha256 = "sha256-5k0iDGj+K2ctI2G3SmGzjDk+E8ZpONP2A3G1ScvNx9s=";
> +  } else {
> +    rev = "dfe0a5090a1ec593ba558b589f092cce29e6256f";
> +    sha256 = "sha256-ZUoNXD1ATEHTrHwW7EBLk7I7gASGv9U/GAYSjBvrQoU=";

```suggestion
    hash = "sha256-ZUoNXD1ATEHTrHwW7EBLk7I7gASGv9U/GAYSjBvrQoU=";
```
