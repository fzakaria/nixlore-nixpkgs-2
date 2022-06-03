From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce4-dev-tools: add hook properly
Date: Fri, 03 Jun 2022 22:51:14 +0000
Message-ID: <173065.c1146433258@nixpkgs.nixlore.dev>
In-Reply-To: <173065@nixpkgs.nixlore.dev>
References: <173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173065#issuecomment-1146433258
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the hook is not liking cross

```
$ nix build ".#pkgsCross.aarch64-multiplatform.xfce.libxfce4util" --keep-going
libxfce4util-aarch64-unknown-linux-gnu> unpacking sources
libxfce4util-aarch64-unknown-linux-gnu> unpacking source archive /nix/store/syfqkvkqvd5yhc7l1p9m6i3d06vvwf6r-source
libxfce4util-aarch64-unknown-linux-gnu> source root is source
libxfce4util-aarch64-unknown-linux-gnu> patching sources
libxfce4util-aarch64-unknown-linux-gnu> xdtAutogenPhase
libxfce4util-aarch64-unknown-linux-gnu> /nix/store/v71fb0j342fsac86wprd55di1r32iy39-xfce4-dev-tools-aarch64-unknown-linux-gnu-4.16.0-dev/nix-support/setup-hook: line 9: /nix/store/8ngw8bkg9hy9zx22475m6cj6hc9ajafr-xfce4-dev-tools-aarch64-unknown-linux-gnu-4.16.0/bin/xdt-autogen: cannot execute binary file: Exec format error
```
