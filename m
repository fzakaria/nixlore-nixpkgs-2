From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: switch to release tarball & fix cross shebang
Date: Sat, 27 Nov 2021 04:04:52 +0000
Message-ID: <147560.c980497704@nixpkgs.nixlore.dev>
In-Reply-To: <147560@nixpkgs.nixlore.dev>
References: <147560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147560#issuecomment-980497704
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-store --query --references $(chase result)
/nix/store/fgy0y973qix6k1byywd5za0qhkrpanih-glibc-aarch64-unknown-linux-gnu-2.33-56
/nix/store/4s84mvbfv0if6v4xg3i3d5shnpnclvfd-fuse-aarch64-unknown-linux-gnu-2.9.9
/nix/store/ahsls4h434g2kkbi36f6s37ah7q5kbic-lvm2-aarch64-unknown-linux-gnu-2.03.12-lib
/nix/store/cqgic24marclwwsaaxk0jka95dy63qxr-bash-5.1-p8-aarch64-unknown-linux-gnu
/nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8
/nix/store/ywfrrgl7ww7sfp9ma5if0iigz6gvbckp-freetype-aarch64-unknown-linux-gnu-2.11.0
/nix/store/9djhjws5h2ykmw102p8y7ga51x6jq2gf-grub-aarch64-unknown-linux-gnu-2.06
 nix why-depends ./result ".#bash"
/nix/store/9djhjws5h2ykmw102p8y7ga51x6jq2gf-grub-aarch64-unknown-linux-gnu-2.06
└───lib/grub/arm64-efi/modinfo.sh: …#!/nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8/bin/bash..# User-co…
    → /nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8
```
will fix this too
