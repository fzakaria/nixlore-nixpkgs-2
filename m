From: "jpdoyle" <jpdoyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Sat, 29 Aug 2020 01:53:01 +0000
Message-ID: <96479.c683217713@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-683217713
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://hydra.nixos.org/build/126109626/nixlog/2
```
machine: must succeed: echo -n supersecret | cryptsetup luksOpen --key-file - /dev/vda3 cryptroot
machine: must succeed: mkfs.ext3 -L nixos /dev/mapper/cryptroot
machine: [   27.947257] systemd-udevd[443]: dm-0: Conflicting device node '/dev/mapper/cryptroot' found, link to '/dev/dm-0' will not be created.
machine: mke2fs 1.45.5 (07-Jan-2020)
```
