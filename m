From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: assorted KDE-related updates and cleanups
Date: Sat, 18 Mar 2023 14:56:15 +0000
Message-ID: <221839.rc1141030820@nixpkgs.nixlore.dev>
In-Reply-To: <221839.patch.c103991d2b06@nixpkgs.nixlore.dev>
References: <221839@nixpkgs.nixlore.dev> <221839.patch.c103991d2b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221839#discussion_r1141030820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kpipewire.nix b/pkgs/desktops/plasma-5/kpipewire.nix
> @@ -19,10 +19,10 @@ mkDerivation {
> [...]
>      plasma-wayland-protocols
> -    libepoxy
>      ffmpeg
>      mesa
>      pipewire
>      wayland
>    ];
> +  propagatedBuildInputs = [ libepoxy ];

because of
```
 ➜ rg epoxy result/
result/include/KPipeWire/dmabufhandler.h
13:#include <epoxy/egl.h>
```
?
