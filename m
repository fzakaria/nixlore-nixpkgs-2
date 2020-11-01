From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 01 Nov 2020 12:31:57 +0000
Message-ID: <102341.rc515616433@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc515607248@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc515607248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r515616433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
> @@ -45,59 +48,55 @@ in
> [...]
> +    pkgconfig
> +    properties-cpp
> +    protobuf
> +    protobufc
> +    SDL2
> +    SDL2_image
> +    systemd
>    ];

According to their reference for snapcarft.yaml yes but I am not sure if this translates 1:1 to NixOS.

https://snapcraft.io/docs/snapcraft-yaml-reference
