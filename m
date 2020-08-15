From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.4.13 -> 10.4.14
Date: Sat, 15 Aug 2020 07:34:52 +0000
Message-ID: <95158.c674362835@nixpkgs.nixlore.dev>
In-Reply-To: <95158@nixpkgs.nixlore.dev>
References: <95158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95158#issuecomment-674362835
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests fail for an unknown reason:
```
patching /nix/store/1jrw092qwwgw5wkf4sqf3qmn9f2y7jbl-extra-utils/bin/scsi_id...
patching /nix/store/1jrw092qwwgw5wkf4sqf3qmn9f2y7jbl-extra-utils/bin/blkid...
testing patched programs...
hello world
245
mdadm - v4.1 - 2018-10-01
-- Looking for dlopen in dl - found
-- Performing Test have_C__ggdb3
output '/nix/store/1jrw092qwwgw5wkf4sqf3qmn9f2y7jbl-extra-utils' is not allowed to refer to the following paths:
  /nix/store/v589pqjhvxrj73g3r0xb41yr84z5pwb7-gcc-9.3.0-lib
cannot build derivation '/nix/store/9paiybhyc41vgwga8f2jzfwchkqifcj8-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6x74q96jpmanw0d2m0yq3yzzkwk40av4-initrd-linux-5.4.57.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jc4ypavw8hnz5jpln10wg1cvwkdc7bgm-nixos-system-mariadb-20.09.git.abd12784443.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wxmyjhi9xyhbaw68c4wbamgkpzaqm96g-nixos-system-mysql57-20.09.git.abd12784443.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w56jq1pqb7fdp2y0vfbl4z7dzxaqjai4-nixos-system-mysql80-20.09.git.abd12784443.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hmvidl3z8g3nbqc1fibdq5kcmsr2xjgz-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hqdicp5ma0pd1nbbrwamzba32mwr7gjz-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rm75cgvrrsb8q8wfc5v70jrnak7fba28-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ijbhhjcxs2i3yksdns3m4s8n1cx8jfw8-nixos-test-driver-mysql.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g6nw5ahsa4lbh1jlksy9l731swkw2rb2-vm-test-run-mysql.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g6nw5ahsa4lbh1jlksy9l731swkw2rb2-vm-test-run-mysql.drv' failed
```
