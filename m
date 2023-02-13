From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.1.0.221006
Date: Mon, 13 Feb 2023 10:23:06 +0000
Message-ID: <201544.c1427688223@nixpkgs.nixlore.dev>
In-Reply-To: <201544@nixpkgs.nixlore.dev>
References: <201544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201544#issuecomment-1427688223
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may not distribute

is covered by [license = lib.licenses.unfree;](https://ryantm.github.io/nixpkgs/stdenv/meta/#lib.licenses.unfree-unfree)

> Unfree package that cannot be redistributed. You can build it yourself, but you cannot redistribute the output of the derivation.

see also [Hosting binary ‘source’ tarballs](https://discourse.nixos.org/t/hosting-binary-source-tarballs/5998) and #145607

> Should I PR it

yes please

> requireFile

using the web archive source should be safe

grep -r -l web.archive.org pkgs/ | xargs grep unfree
```
pkgs/games/tetrio-desktop/default.nix
pkgs/games/ue4demos/default.nix
pkgs/misc/cups/drivers/kyodialog/default.nix
pkgs/misc/cups/drivers/kyocera/default.nix
pkgs/os-specific/linux/intel-ocl/default.nix
pkgs/tools/filesystems/yandex-disk/default.nix
pkgs/tools/misc/memtest86-efi/default.nix
pkgs/tools/networking/burpsuite/default.nix
pkgs/development/tools/analysis/ida-free/default.nix
pkgs/data/fonts/helvetica-neue-lt-std/default.nix
pkgs/data/fonts/vista-fonts-chs/default.nix
pkgs/data/fonts/linja-pi-pu-lukin/default.nix
pkgs/applications/misc/parsec/bin.nix
pkgs/applications/science/medicine/aliza/default.nix
pkgs/applications/video/filebot/default.nix
pkgs/applications/video/flirc/default.nix
pkgs/applications/audio/renoise/default.nix
pkgs/applications/audio/bespokesynth/default.nix
pkgs/applications/audio/losslessaudiochecker/default.nix
pkgs/applications/audio/soundwireserver/default.nix
pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
pkgs/applications/networking/instant-messengers/viber/default.nix
pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
pkgs/applications/networking/mailreaders/bluemail/default.nix
pkgs/applications/networking/tetrd/default.nix
pkgs/applications/networking/remote/aws-workspaces/default.nix
pkgs/applications/graphics/odafileconverter/default.nix
pkgs/applications/version-management/p4v/default.nix
pkgs/applications/version-management/p4d/default.nix
pkgs/applications/office/banana-accounting/default.nix
pkgs/applications/office/clockify/default.nix
```
