From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Fri, 07 Jul 2023 09:03:23 +0000
Message-ID: <241690.rc1255504381@nixpkgs.nixlore.dev>
In-Reply-To: <241690.rc1254923213@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev> <241690.rc1254923213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#discussion_r1255504381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -0,0 +1,263 @@
> [...]
> +  nixbldUsers = listToAttrs (map makeNixBuildUser (range 1 cfg.nrBuildUsers));
> +
> +in
> +
> +{
> +  imports = [
> +    ../../config/nix.nix
> +

#242028
