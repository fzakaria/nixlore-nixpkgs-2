From: "sealor" <sealor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [pkgs.linux_rpi4] Out-of-date & cannot build.
Date: Thu, 16 Dec 2021 18:12:25 +0000
Message-ID: <141470.c996059726@nixpkgs.nixlore.dev>
In-Reply-To: <141470@nixpkgs.nixlore.dev>
References: <141470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141470#issuecomment-996059726
X-GitHub-Login: sealor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that I have the same problem.
After setting `boot.kernelPackages = pkgs.linuxPackages_rpi3;` the rebuild fails with the following error message:

```
[...]
root module: ext2
  copying dependency: /nix/store/4ahwzl25nz7bqsqydkc7l8q7lnjvj4b7-linux-5.10.52-1.20210805-modules/lib/modules/5.10.52/kernel/fs/ext2/ext2.ko.xz
root module: ext4
  builtin dependency: ext4
root module: ahci
modprobe: FATAL: Module ahci not found in directory /nix/store/4ahwzl25nz7bqsqydkc7l8q7lnjvj4b7-linux-5.10.52-1.20210805-modules/lib/modules/5.10.52
builder for '/nix/store/mrr310qyphcb5mn218547yl9qi96z8gv-linux-5.10.52-1.20210805-modules-shrunk.drv' failed with exit code 1
cannot build derivation '/nix/store/k98qavxcv3qlc8wlkqm2dlq1sbbbrck4-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r171hpg4d75iyrx0ffjx5h7m3w9ifn3z-initrd-linux-5.10.52-1.20210805.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/52r52bw4clbv3jikzawxb98hmy0kn3ja-nixos-system-raspi-21.11.334415.7d5ec2a2b4e.drv': 1 dependencies couldn't be built
error: build of '/nix/store/52r52bw4clbv3jikzawxb98hmy0kn3ja-nixos-system-raspi-21.11.334415.7d5ec2a2b4e.drv' failed
```
Exit code: `100`

I would like to fix this but I do not have enough experience. Could someone help?
Thx!
