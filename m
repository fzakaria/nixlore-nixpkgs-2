From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd: add verbose option
Date: Mon, 04 Jan 2021 05:41:45 +0000
Message-ID: <108294.rc551126686@nixpkgs.nixlore.dev>
In-Reply-To: <108294.patch.bc1b5fdfe09e@nixpkgs.nixlore.dev>
References: <108294@nixpkgs.nixlore.dev> <108294.patch.bc1b5fdfe09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108294#discussion_r551126686
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -274,6 +274,8 @@ let
>        ${pkgs.buildPackages.busybox}/bin/ash -n $target
>      '';
>  
> +    verbose = config.boot.initrd.verbose;

Why not add this to the `inherit (config.boot.initrd)` line below?
