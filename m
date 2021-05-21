From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Fri, 21 May 2021 12:56:23 +0000
Message-ID: <123725.c845931036@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-845931036
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fkms-3d overlay can't be built with `boot.kernelPackages = pkgs.linuxPackages_latest;`:
```
Applying overlay rpi4-vc4-fkms-v3d-overlay to bcm2711-rpi-4-b.dtb

Failed to apply '/nix/store/igz72xqn4w32hgbgiz8ab4493kj87j63-rpi4-vc4-fkms-v3d-overlay-dtbo': FDT_ERR_NOTFOUND
builder for '/nix/store/5ma90bwh3j5ljg5p078yf8x5h19m7ixn-device-tree-overlays.drv' failed with exit code 1
cannot build derivation '/nix/store/amm3mv4c7hy203gbx9w1y3i044phry7w-nixos-system-rpi4-21.05pre-git.drv': 1 dependencies couldn't be built
```
