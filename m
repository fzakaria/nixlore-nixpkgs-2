From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Mon, 26 Sep 2022 15:24:28 +0000
Message-ID: <189113.rc980190594@nixpkgs.nixlore.dev>
In-Reply-To: <189113.rc961408313@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev> <189113.rc961408313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113#discussion_r980190594
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
> @@ -31,6 +31,7 @@ let
>  in
>  
>  {
> +  nix.registry.nixpkgs.flake = (import (pkgs.path + "/flake.nix")).outputs { self.outPath = pkgs.path; };

This suggestion is even better https://github.com/NixOS/nixpkgs/pull/189113#discussion_r979430317
