From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Thu, 20 Oct 2022 09:47:49 +0000
Message-ID: <196817.rc1000406360@nixpkgs.nixlore.dev>
In-Reply-To: <196817.patch.d155128b531a@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.patch.d155128b531a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1000406360
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -21,75 +38,73 @@ let
> [...]
> -    gamemode # programs.gamemode.enable
> +    xdpyinfo
> +    imagemagick
> +    procps
> +
> +    gamescope
>      mangohud
> +    vmtouch

These three dependencies (`gamescope`, `mangohud` and `vmtouch`) are optional, and works fine if installed through `environment.systemPackages`. Tell me if it'd be better to be included or optional.
