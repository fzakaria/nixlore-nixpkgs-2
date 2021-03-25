From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-overlayfs: 1.4.0 -> 1.5.0
Date: Thu, 25 Mar 2021 16:08:32 +0000
Message-ID: <117596.c807015395@nixpkgs.nixlore.dev>
In-Reply-To: <117596@nixpkgs.nixlore.dev>
References: <117596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117596#issuecomment-807015395
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117596` at af48bb70 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- buildah
- nix-prefetch-docker
- podman
- skopeo

  1 package built successfully:

- fuse-overlayfs

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/fuse-overlayfs/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 117596` at af48bb70 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- buildah
- nix-prefetch-docker
- podman
- skopeo

  1 package built successfully:

- fuse-overlayfs

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/fuse-overlayfs/default.nix:23:5:
```
   |
23 |     license = licenses.gpl3;
   |     ^
```
