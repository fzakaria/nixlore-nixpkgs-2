From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Sun, 25 Dec 2022 09:44:03 +0000
Message-ID: <207466.rc1056926504@nixpkgs.nixlore.dev>
In-Reply-To: <207466.rc1056863455@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev> <207466.rc1056863455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#discussion_r1056926504
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -107,6 +108,14 @@ while [ "$#" -gt 0 ]; do
>          fi
>          shift 1
>          ;;
> +      --specialisation-name|-c)

No need IMO. `--profile` could possibly a path, but `--specialisation` is unambiguous
