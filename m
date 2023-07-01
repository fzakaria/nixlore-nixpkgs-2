From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Sat, 01 Jul 2023 23:50:05 +0000
Message-ID: <240990.rc1249011033@nixpkgs.nixlore.dev>
In-Reply-To: <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1249011033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -235,6 +235,7 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>    # Not a library, but we do want it to be built for every qt version there
>    # is, to allow users to choose the right build if needed.
>    sddm = callPackage ../applications/display-managers/sddm { };
> +  sddm-catppuccin = callPackage ../applications/display-managers/sddm/sddm-catppuccin.nix {};

In qt packages only offficial qt things or libraries are meant to be put in. The theme should just live in top-level.
