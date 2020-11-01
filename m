From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sun, 01 Nov 2020 14:10:19 +0000
Message-ID: <102341.rc515626999@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc515607248@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc515607248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r515626999
X-GitHub-Login: FRidh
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

Please set `strictDeps = true;`, that should help identifying which are `nativeBuildInputs`.
