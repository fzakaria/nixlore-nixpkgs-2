From: "mrpink76" <mrpink76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Wed, 06 Apr 2022 15:57:28 +0000
Message-ID: <167181.c1090435701@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1090435701
X-GitHub-Login: mrpink76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I got it working after testing another image:
nixos-sd-image-21.05.4726.530a53dcbc9-aarch64-linux.img

After that: nixos-rebuild switch seems to work and I am able to boot into the new configuration.

Let's see if I run into more obstacles...

Other tested images that were broken:
nixos-sd-image-21.11.336792.6f88260faaa-aarch64-linux.img
nixos-sd-image-21.11.336820.af0a9bc0e53-aarch64-linux.img
nixos-sd-image-21.11.336824.ccb90fb9e11-aarch64-linux.img
