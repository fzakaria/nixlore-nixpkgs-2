From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Sun, 24 Sep 2023 22:17:35 +0000
Message-ID: <241518.rc1335253246@nixpkgs.nixlore.dev>
In-Reply-To: <241518.rc1335250631@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev> <241518.rc1335250631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#discussion_r1335253246
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -681,6 +681,7 @@ in {
>  
>      environment.profiles = [
>        "$HOME/.nix-profile"
> +      "\${XDG_STATE_HOME:-$HOME/.local/state}/nix/profile"

Yeah I had to try both variations
