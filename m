From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 01 Oct 2023 01:09:44 +0000
Message-ID: <257063.rc1342030280@nixpkgs.nixlore.dev>
In-Reply-To: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1342030280
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    # Install required files
> +    export LUNARVIM_BASE_DIR="$out/base"
> +    mkdir $LUNARVIM_BASE_DIR
> +    cp init.lua $LUNARVIM_BASE_DIR
> +    cp -r {lua,snapshots} $LUNARVIM_BASE_DIR
> +
> +    # Create laucher script

```suggestion
    # Create launcher script
```
