From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Sat, 24 Dec 2022 20:27:27 +0000
Message-ID: <207466.rc1056870535@nixpkgs.nixlore.dev>
In-Reply-To: <207466.rc1056863455@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev> <207466.rc1056863455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#discussion_r1056870535
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -107,6 +108,14 @@ while [ "$#" -gt 0 ]; do
>          fi
>          shift 1
>          ;;
> +      --specialisation-name|-c)

I like `--specialisation` better as well, but I wanted for it to be symmetric with `--profile-name` 👀
