From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: Parity between extraPackages defaultText and default
Date: Wed, 17 Mar 2021 15:11:42 +0000
Message-ID: <116625.rc596110676@nixpkgs.nixlore.dev>
In-Reply-To: <116625.patch.5be8697a339f@nixpkgs.nixlore.dev>
References: <116625@nixpkgs.nixlore.dev> <116625.patch.5be8697a339f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116625#discussion_r596110676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -90,7 +90,7 @@ in {
>          rxvt-unicode # For backward compatibility (old default terminal)
>        ];
>        defaultText = literalExample ''
> -        with pkgs; [ swaylock swayidle xwayland rxvt-unicode dmenu ];
> +        with pkgs; [ swaylock swayidle xwayland rxvt-unicode alacritty dmenu ];

```suggestion
        with pkgs; [ swaylock swayidle rxvt-unicode alacritty dmenu ];
```
