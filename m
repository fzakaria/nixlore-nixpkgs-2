From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Fri, 25 Sep 2020 15:58:06 +0000
Message-ID: <98629.rc495083749@nixpkgs.nixlore.dev>
In-Reply-To: <98629.rc494460598@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev> <98629.rc494460598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#discussion_r495083749
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fontconfig-default-fonts.nix b/nixos/tests/fontconfig-default-fonts.nix
> @@ -8,6 +8,7 @@ import ./make-test-python.nix ({ lib, ... }:
>    ];
>  
>    machine = { config, pkgs, ... }: {
> +    fonts.fontconfig.enable = true;
>      fonts.enableDefaultFonts = true; # Background fonts
>      fonts.fonts = with pkgs; [

@lheckemann Yeah, I think throwing an error would be okay.
