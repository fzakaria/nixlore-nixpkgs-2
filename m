From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Mon, 21 Nov 2022 20:06:07 +0000
Message-ID: <196817.rc1028471381@nixpkgs.nixlore.dev>
In-Reply-To: <196817.patch.d155128b531a@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.patch.d155128b531a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1028471381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -21,75 +39,77 @@ let
> [...]
> +    gamescope
>      mangohud
> +    vmtouch
> +    wine
>    ];
>  
>    format = "other";
> -  strictDeps = false; # broken with gobject-introspection setup hook, see https://github.com/NixOS/nixpkgs/issues/56943

Artturin should have fixed that by now if gobject-introspection is in nativeBuildInputs.
