From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Thu, 28 Sep 2023 11:19:46 +0000
Message-ID: <257400.rc1339966812@nixpkgs.nixlore.dev>
In-Reply-To: <257400.patch.21fed88e1cf2@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev> <257400.patch.21fed88e1cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#discussion_r1339966812
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/deepin-pw-check/default.nix b/pkgs/desktops/deepin/go-package/deepin-pw-check/default.nix
> @@ -16,20 +12,18 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-v1Z4ArkrejjOCO1vD+BhfEl9pTfuvKgLM6Ont0IUCQk=";
> +    hash = "sha256-kBrkcB0IWGUV4ZrkFzwdPglRgDcnVvYDFhTXS20pKOk=";
>    };
>  
> -  goDeps = ./deps.nix;
> +  vendorSha256 = "sha256-L0vUEkUN70Hrx5roIvTfaZBHbbq7mf3WpQJeFAMU5HY=";

```suggestion
  vendorHash = "sha256-L0vUEkUN70Hrx5roIvTfaZBHbbq7mf3WpQJeFAMU5HY=";
```
