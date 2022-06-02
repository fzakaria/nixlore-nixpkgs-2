From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Thu, 02 Jun 2022 20:44:39 +0000
Message-ID: <147503.rc888398318@nixpkgs.nixlore.dev>
In-Reply-To: <147503.rc888295553@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev> <147503.rc888295553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#discussion_r888398318
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19287,6 +19287,11 @@ with pkgs;
>  
>    libversion = callPackage ../development/libraries/libversion { };
>  
> +  libvgm = callPackage ../development/libraries/libvgm {
> +    inherit (darwin.apple_sdk.frameworks) CoreAudio AudioToolbox;
> +    inherit (darwin) libiconv;

Done.
