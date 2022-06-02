From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Thu, 02 Jun 2022 19:07:23 +0000
Message-ID: <147503.rc888295553@nixpkgs.nixlore.dev>
In-Reply-To: <147503.patch.1bab0eb399a7@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev> <147503.patch.1bab0eb399a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#discussion_r888295553
X-GitHub-Login: SuperSandro2000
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

same here
