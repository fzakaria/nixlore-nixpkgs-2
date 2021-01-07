From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.48.0 -> 1.49.0
Date: Thu, 07 Jan 2021 10:16:04 +0000
Message-ID: <108635.rc553234665@nixpkgs.nixlore.dev>
In-Reply-To: <108635.patch.dde8ad8d125a@nixpkgs.nixlore.dev>
References: <108635@nixpkgs.nixlore.dev> <108635.patch.dde8ad8d125a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108635#discussion_r553234665
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_49.nix b/pkgs/development/compilers/rust/1_49.nix
> @@ -33,20 +33,20 @@ import ./default.nix {
>  
>    # Note: the version MUST be one version prior to the version we're
>    # building
> -  bootstrapVersion = "1.47.0";
> +  bootstrapVersion = "1.48.0";
>  
>    # fetch hashes by running `print-hashes.sh 1.45.2`

```suggestion
  # fetch hashes by running `print-hashes.sh ${bootstrapVersion}`
```
