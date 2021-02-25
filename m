From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Thu, 25 Feb 2021 08:22:12 +0000
Message-ID: <114297.c785711815@nixpkgs.nixlore.dev>
In-Reply-To: <114297@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#issuecomment-785711815
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, all the changes under `nixos/` and `pkgs/tools/virtualization/nixos-container/` are trivial. The others would require some more accurate testing and possibly a double check from the maintainers.

- [x] nixos/modules/config/users-groups.nix 
- [x] nixos/modules/installer/tools/tools.nix 
- [x] nixos/modules/programs/command-not-found/command-not-found.nix 
- [x] nixos/modules/programs/command-not-found/command-not-found.pl 
- [x] nixos/modules/system/activation/switch-to-configuration.pl 
- [x] nixos/modules/system/activation/top-level.nix 
- [x] nixos/modules/system/boot/loader/grub/grub.nix 
- [x] nixos/modules/system/etc/etc.nix 
- [x] nixos/modules/testing/service-runner.nix 
- [x] pkgs/applications/graphics/feh/default.nix 
- [x] pkgs/build-support/writers/default.nix 
- [x] pkgs/development/tools/misc/icon-naming-utils/default.nix 
- [x] pkgs/misc/screensavers/xscreensaver/default.nix 
- [ ] pkgs/os-specific/linux/apparmor/default.nix 
- [x] pkgs/os-specific/linux/rdma-core/default.nix 
- [ ] pkgs/tools/backup/store-backup/default.nix 
- [x] pkgs/tools/backup/znapzend/default.nix 
- [x] pkgs/tools/filesystems/file-rename/default.nix 
- [x] pkgs/tools/misc/lbdb/default.nix 
- [ ] pkgs/tools/networking/tgt/default.nix 
- [x] pkgs/tools/package-management/dpkg/default.nix 
- [x] pkgs/tools/virtualization/nixos-container/default.nix 
- [x] pkgs/tools/virtualization/nixos-container/nixos-container.pl
