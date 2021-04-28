From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 5.11 -> 5.11.1
Date: Wed, 28 Apr 2021 04:57:38 +0000
Message-ID: <120967.c828143603@nixpkgs.nixlore.dev>
In-Reply-To: <120967@nixpkgs.nixlore.dev>
References: <120967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120967#issuecomment-828143603
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120967` at 8252d032 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- bareos
- gnome3.gnome-books
- gnome3.gnome-documents
- samba4Full
- sambaFull
- xmonad_log_applet

  104 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- btrbk
- bubblemail
- calls
- cantata
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- ...

  26 packages built successfully:

- bedup (python38Packages.bedup)
- bees
- btrfs-progs
- buildah
- buildah-unwrapped
- charliecloud
- compsize
- containerd
- cri-o
- cri-o-unwrapped
- dive
- docker (docker-edge ,docker_20_10)
- docker-gc
- dockle
- dysnomia
- glusterfs
- grype
- ignite
- nix-prefetch-docker
- out-of-tree
- podman
- podman-unwrapped
- python38Packages.jupyter-repo2docker
- skopeo
- snapper
- udisks (udisks2)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/btrfs-progs/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
