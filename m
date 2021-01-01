From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: enable generation of thumbnailer file
Date: Fri, 01 Jan 2021 18:53:19 +0000
Message-ID: <107632.c753367526@nixpkgs.nixlore.dev>
In-Reply-To: <107632@nixpkgs.nixlore.dev>
References: <107632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107632#issuecomment-753367526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also where's that `gpl2` coming from, it appears not to be set for `xfce.tumbler`:
> In: `pkgs/desktops/xfce/core/tumbler/default.nix`:
> 
> ```
>   meta = {
>     description = "A D-Bus thumbnailer service";
>   };
> ```
> 
> EDIT: Right, so it's from `pkgs/desktops/xfce/mkXfceDerivation.nix`. Changing that is beyond the scope of this PR imo.

> This is a semi-automatic executed nixpkgs-review.

> Please fix at least the ones listed with your changed packages:
