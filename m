From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: init at 0.6.1
Date: Thu, 15 Jul 2021 17:29:27 +0000
Message-ID: <129902.rc670672369@nixpkgs.nixlore.dev>
In-Reply-To: <129902.rc670657596@nixpkgs.nixlore.dev>
References: <129902@nixpkgs.nixlore.dev> <129902.rc670657596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129902#discussion_r670672369
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swayr/icon-paths.patch b/pkgs/tools/wayland/swayr/icon-paths.patch
> @@ -0,0 +1,17 @@
> [...]
> ++                "/run/current-system/sw/share/icons/hicolor/48x48/apps".to_string(),
> ++                "/run/current-system/sw/share/pixmaps".to_string(),
> ++                "~/.nix-profile/share/icons/hicolor/scalable/apps".to_string(),
> ++                "~/.nix-profile/share/icons/hicolor/48x48/apps".to_string(),
> ++                "~/.nix-profile/share/pixmaps".to_string(),
> +                 "/usr/share/icons/hicolor/scalable/apps".to_string(),
> +                 "/usr/share/icons/hicolor/48x48/apps".to_string(),
> +                 "/usr/share/pixmaps".to_string(),

people could be using nix on other distros
