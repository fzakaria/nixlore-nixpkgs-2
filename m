From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Sat, 21 Jan 2023 14:21:49 +0000
Message-ID: <157101.c1399260749@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1399260749
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > use this overlay to enable experimental features in waybar
> > ```nix
> >   nixpkgs.overlays = [
> >     (self: super: {
> >       waybar = super.waybar.overrideAttrs (oldAttrs: {
> >         mesonFlags = oldAttrs.mesonFlags ++ [ "-Dexperimental=true" ];
> >       });
> >     })
> >   ];
> > ```
> 
> How to do it on arch ?

see the `Applying overlays automatically` section
https://nixos.wiki/wiki/Overlays
```
[
  (...)
]
```
