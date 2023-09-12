From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Tue, 12 Sep 2023 17:42:21 +0000
Message-ID: <253203.rc1323369749@nixpkgs.nixlore.dev>
In-Reply-To: <253203.r1622809316@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.r1622809316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1323369749
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    desktopName = "AM2R Launcher";
> +    name = "am2rlauncher";
> +    exec = "AM2Rlauncher.Gtk";
> +    icon = "am2r";
> +    comment = meta.description;
> +    type = "Application";
> +    categories = [ "Game" ];
> +  })];

There is already a .desktop file in https://github.com/AM2R-Community-Developers/AM2RLauncher/blob/main/AM2RLauncher/distribution/linux/AM2RLauncher.desktop

The exec there is `AM2RLauncher` instead of `AM2RLauncher.Gtk`, though. The [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=am2rlauncher) (linked in the README, I don't know if it's official) renames the executable to fit the .desktop file.
