From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add --use-substitutes option
Date: Thu, 10 Jun 2021 21:37:58 +0000
Message-ID: <126544.rc649549532@nixpkgs.nixlore.dev>
In-Reply-To: <126544.patch.bf185eaa6935@nixpkgs.nixlore.dev>
References: <126544@nixpkgs.nixlore.dev> <126544.patch.bf185eaa6935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126544#discussion_r649549532
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -60,6 +61,9 @@ while [ "$#" -gt 0 ]; do
>          upgrade=1
>          upgrade_all=1
>          ;;
> +      --use-substitutes)

```suggestion
      -s|--use-substitutes)
```

For consistency with nix-copy-closure.
