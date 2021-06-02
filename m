From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.27 -> 0.3.30
Date: Wed, 02 Jun 2021 01:04:49 +0000
Message-ID: <125311.rc643581048@nixpkgs.nixlore.dev>
In-Reply-To: <125311.patch.c702cc43213d@nixpkgs.nixlore.dev>
References: <125311@nixpkgs.nixlore.dev> <125311.patch.c702cc43213d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125311#discussion_r643581048
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -128,15 +134,15 @@ let
>  
>      postInstall = ''
>        pushd .
> -      cd $out
> +      cd $out/share

Why not just pushd instead of cd?
