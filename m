From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add --use-substitutes option
Date: Thu, 10 Jun 2021 21:42:04 +0000
Message-ID: <126544.rc649551700@nixpkgs.nixlore.dev>
In-Reply-To: <126544.rc649549532@nixpkgs.nixlore.dev>
References: <126544@nixpkgs.nixlore.dev> <126544.rc649549532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126544#discussion_r649551700
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -60,6 +61,9 @@ while [ "$#" -gt 0 ]; do
>          upgrade=1
>          upgrade_all=1
>          ;;
> +      --use-substitutes)

I left it off because I thought another already took it, guess not :)
