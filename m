From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: fix for us keyboard layouts
Date: Tue, 07 Jul 2020 21:18:01 +0000
Message-ID: <92629.rc451149008@nixpkgs.nixlore.dev>
In-Reply-To: <92629.patch.7ad984fa9752@nixpkgs.nixlore.dev>
References: <92629@nixpkgs.nixlore.dev> <92629.patch.7ad984fa9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92629#discussion_r451149008
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -55,6 +56,7 @@ let
>      wine
>      fluidsynth
>      xorgserver
> +    xorg.xkbcomp

```suggestion
    xorg.setxkbmap 
```
