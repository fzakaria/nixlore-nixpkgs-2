From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add option to influence override strategies in systemd units
Date: Wed, 26 Oct 2022 16:16:00 +0000
Message-ID: <186314.rc1005892731@nixpkgs.nixlore.dev>
In-Reply-To: <186314.rc1005620476@nixpkgs.nixlore.dev>
References: <186314@nixpkgs.nixlore.dev> <186314.rc1005620476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186314#discussion_r1005892731
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -187,11 +187,14 @@ in rec {
>          done
>        done
>  
> -      # Symlink all units defined by systemd.units. If these are also
> -      # provided by systemd or systemd.packages, then add them as
> +      # Symlink units defined by systemd.units where override strategie

Thanks, updated my PR
