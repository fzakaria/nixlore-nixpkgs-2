From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: expose -L flag
Date: Tue, 11 Jan 2022 11:53:34 +0000
Message-ID: <154514.rc782073754@nixpkgs.nixlore.dev>
In-Reply-To: <154514.rc782070596@nixpkgs.nixlore.dev>
References: <154514@nixpkgs.nixlore.dev> <154514.rc782070596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154514#discussion_r782073754
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -107,9 +107,12 @@ while [ "$#" -gt 0 ]; do
>          ;;
>        --flake)
>          flake="$1"
> -        flakeFlags=(--extra-experimental-features 'nix-command flakes')
> +        flakeFlags+=(--extra-experimental-features 'nix-command flakes')
>          shift 1
>          ;;
> +      -L)

Oh, you're absolutely right, I didn't notice that because of the long line :sweat_smile:
