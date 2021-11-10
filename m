From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphinEmu{Master}: removed unnecesary symlink, rename to dolphin-emu{-beta}
Date: Wed, 10 Nov 2021 17:55:21 +0000
Message-ID: <145384.rc746843163@nixpkgs.nixlore.dev>
In-Reply-To: <145384.patch.34503b8bb784@nixpkgs.nixlore.dev>
References: <145384@nixpkgs.nixlore.dev> <145384.patch.34503b8bb784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145384#discussion_r746843163
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4571,8 +4571,8 @@ with pkgs;
>  
>    dotnetfx40 = callPackage ../development/libraries/dotnetfx40 { };
>  
> -  dolphinEmu = callPackage ../misc/emulators/dolphin-emu { };
> -  dolphinEmuMaster = qt5.callPackage ../misc/emulators/dolphin-emu/master.nix {

Please add aliases to the old names on `pkgs/top-level/aliases.nix` to avoid breaking old configurations.
