From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 21:57:46 +0000
Message-ID: <146714.rc753718950@nixpkgs.nixlore.dev>
In-Reply-To: <146714.patch.03e35cfb6579@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.patch.03e35cfb6579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753718950
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/0001-Disable-menu_show_core_updater.patch b/pkgs/misc/emulators/retroarch/0001-Disable-menu_show_core_updater.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/retroarch.cfg
> ++++ b/retroarch.cfg
> +@@ -681,7 +681,7 @@
> + # menu_show_online_updater = true
> +
> + # If disabled, will hide the ability to update cores (and core info files) inside the menu.
> +-# menu_show_core_updater = true
> ++menu_show_core_updater = false

Does this disable manually installed cores too? I don’t know if anyone actually does this but I thought in the past you could imperitively install cores in the UI. If this can be enabled manually in the UI that would be alright.
