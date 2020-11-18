From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedora-backgrounds.f33: init at 33.0.7
Date: Wed, 18 Nov 2020 09:26:30 +0000
Message-ID: <103622.rc525934553@nixpkgs.nixlore.dev>
In-Reply-To: <103622.rc525911413@nixpkgs.nixlore.dev>
References: <103622@nixpkgs.nixlore.dev> <103622.rc525911413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103622#discussion_r525934553
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/fedora-backgrounds/default.nix b/pkgs/data/misc/fedora-backgrounds/default.nix
> @@ -0,0 +1,25 @@
> +{ callPackage, lib, fetchurl }:
> +
> +let
> +  fedoraBackground = callPackage ./generic.nix { };
> +in {
> +  f32 = fedoraBackground rec {
> +    fedoraVersion = "32";

Thanks, that's indeed much nicer. Fixed.
