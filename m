From: "knightfallxz" <knightfallxz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Tue, 17 Jan 2023 19:14:34 +0000
Message-ID: <157101.c1385923961@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1385923961
X-GitHub-Login: knightfallxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use this overlay to enable experimental features in waybar
> 
> ```nix
>   nixpkgs.overlays = [
>     (self: super: {
>       waybar = super.waybar.overrideAttrs (oldAttrs: {
>         mesonFlags = oldAttrs.mesonFlags ++ [ "-Dexperimental=true" ];
>       });
>     })
>   ];
> ```

How to do it on arch ?
