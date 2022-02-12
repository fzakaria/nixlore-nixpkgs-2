From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package pcmemtest
Date: Sat, 12 Feb 2022 06:17:29 +0000
Message-ID: <156884.c1037013756@nixpkgs.nixlore.dev>
In-Reply-To: <156884@nixpkgs.nixlore.dev>
References: <156884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156884#issuecomment-1037013756
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've had a first go at this here
https://github.com/evils/nixpkgs/blob/pcmemtest/pkgs/tools/misc/pcmemtest/default.nix
the selecting of 32 or 64 bit could maybe be done by detecting the build target?

the ISO it makes seems to work
i'm not sure how to use the other outputs in NixOS yet
copying most of `nixos/modules/system/boot/loader/grub/memtest.nix` and parts of `nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix` may suffice, but i haven't looked into it further

the ISO could maybe be built unconditionally, but the hash of the other outputs changes when that target is built
