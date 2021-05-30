From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btrfs-progs: build from source, not release tarball
Date: Sun, 30 May 2021 16:57:39 +0000
Message-ID: <124974.c851029779@nixpkgs.nixlore.dev>
In-Reply-To: <124974@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974#issuecomment-851029779
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124974` at 50f367aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  114 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- bareos
- bedup (python38Packages.bedup)
- bees
- btrbk
- bubblemail
- buildah
- calls
- cantata
- ...

  16 packages built successfully:

- btrfs-progs
- buildah-unwrapped
- charliecloud
- compsize
- containerd
- cri-o-unwrapped
- dive
- docker (docker-edge ,docker_20_10)
- docker-gc
- dockle
- fn-cli
- grype
- nix-prefetch-docker
- podman-unwrapped
- skopeo
- udisks (udisks2)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/btrfs-progs/default.nix:65:5:
```
   |
65 |     license = licenses.gpl2;
   |     ^
```
