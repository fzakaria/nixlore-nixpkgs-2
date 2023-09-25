From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/generic-extlinux-compatible:_implement_ap?= =?utf-8?q?pend_secrets_to_initrd=E2=80=A6?=
Date: Mon, 25 Sep 2023 10:45:33 +0000
Message-ID: <240358.c1733417213@nixpkgs.nixlore.dev>
In-Reply-To: <240358@nixpkgs.nixlore.dev>
References: <240358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240358#issuecomment-1733417213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Channel is [blocked](https://hydra.nixos.org/build/236229201).  I _think_ this is the PR which caused it
```
$ nix build -f nixos/release.nix sd_image.aarch64-linux
error: builder for '/nix/store/mvxrg4vdp1w0j2zhq7f3fifz399swdck-ext4-fs.img.zst.drv' failed with exit code 1;
       last 1 log lines:
       > chown: changing ownership of './files/boot/nixos/qlyaznkh3aqd123l3h0s24pvz8fbbpcj-nixos-system-nixos-23.11pre130979.gfedcba-initramfs-with-secrets': Invalid argument
       For full logs, run 'nix log /nix/store/mvxrg4vdp1w0j2zhq7f3fifz399swdck-ext4-fs.img.zst.drv'.
error: 1 dependencies of derivation '/nix/store/yggdzh3z28pl7g2v1g6icbf5ima59f82-nixos-sd-image-23.11pre130979.gfedcba-aarch64-linux.img.drv' failed to build
```
