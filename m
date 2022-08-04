From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Thu, 04 Aug 2022 16:26:23 +0000
Message-ID: <182218.rc938006143@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r938006143
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, libXtst
> +, libXi
> +, libXrandr
> +, libXinerama
> +}:
> +
> +let
> +  dataDir = "var/lib/xppend1v2";

On a second look I do think it would be best to just match upstream, instead of renaming this ourselves. That could be confusing to people following upstream documentation, or fixes from other distrobutions.
