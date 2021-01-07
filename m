From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: add darwin support
Date: Thu, 07 Jan 2021 03:32:57 +0000
Message-ID: <108632.rc553090215@nixpkgs.nixlore.dev>
In-Reply-To: <108632.rc553081073@nixpkgs.nixlore.dev>
References: <108632@nixpkgs.nixlore.dev> <108632.rc553081073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108632#discussion_r553090215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -33,13 +44,15 @@ let
> [...]
>      egl-wayland
>      wayland
>      libGLU
>      libGL
> -    fontconfig
> -    freetype
> +  ];
> +  darwinRuntimeDeps = [

Yes please.
