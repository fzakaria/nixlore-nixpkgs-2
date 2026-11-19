From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: add exportOnShutdown option, set in installer
Date: Thu, 19 Nov 2026 04:57:05 +0000
Message-ID: <590221.rc4624503170@nixpkgs.nixlore.dev>
In-Reply-To: <590221.patch.032b0ee7846a@nixpkgs.nixlore.dev>
References: <590221@nixpkgs.nixlore.dev> <590221.patch.032b0ee7846a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590221#discussion_r4624503170
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119045705.zV6eNutQNRmPXXUvEheqmvfzBZlV6gSNCHB7bfK4Zds@z>

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -117,6 +117,10 @@ with lib;
>      # remove warning about unset mail
>      boot.swraid.mdadmConf = "PROGRAM ${pkgs.coreutils}/bin/true";
>  
> +    # Export pools so they may be re-imported (without `zppol import -f`) on a

```suggestion
    # Export pools so they may be re-imported (without `zpool import -f`) on a
```

typo
