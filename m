From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Sun, 24 Sep 2023 21:56:06 +0000
Message-ID: <241518.rc1335250974@nixpkgs.nixlore.dev>
In-Reply-To: <241518.rc1335250631@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev> <241518.rc1335250631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#discussion_r1335250974
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -681,6 +681,7 @@ in {
>  
>      environment.profiles = [
>        "$HOME/.nix-profile"
> +      "\${XDG_STATE_HOME:-$HOME/.local/state}/nix/profile"

Escaping with `''` is for multi-line strings, single line strings just use `\` AFAIK.
