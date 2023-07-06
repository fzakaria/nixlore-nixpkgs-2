From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 21:10:52 +0000
Message-ID: <241690.rc1254923213@nixpkgs.nixlore.dev>
In-Reply-To: <241690.patch.c83ad0598b51@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev> <241690.patch.c83ad0598b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#discussion_r1254923213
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


isn't this already included in the modules list?
