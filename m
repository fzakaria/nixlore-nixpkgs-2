From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 07 Jan 2021 19:54:44 +0000
Message-ID: <107382.c756346376@nixpkgs.nixlore.dev>
In-Reply-To: <107382@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#issuecomment-756346376
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run more tests today and everything looks fine:

- [x] nixosTests.containers-restart_networking
- [x] nixosTests.initrdNetwork
- [x] nixosTests.installer.bcache
- [x] nixosTests.installer.btrfsSimple
- [x] nixosTests.installer.btrfsSubvolDefault
- [x] nixosTests.installer.btrfsSubvols
- [x] nixosTests.installer.encryptedFSWithKeyfile
- [x] nixosTests.installer.grub1
- [x] nixosTests.installer.luksroot
- [x] nixosTests.installer.luksroot-format1
- [x] nixosTests.installer.luksroot-format2
- [x] nixosTests.installer.lvm
- [x] nixosTests.installer.separateBoot
- [x] nixosTests.installer.separateBootFat
- [x] nixosTests.installer.simple
- [x] nixosTests.installer.simpleLabels
- [x] nixosTests.installer.simpleProvided
- [x] nixosTests.installer.simpleSpecialised
- [x] nixosTests.installer.simpleUefiGrub
- [x] nixosTests.installer.simpleUefiGrubSpecialisation
- [x] nixosTests.installer.simpleUefiSystemdBoot (fails as of 7b72e86481c09b25b44fc319aff596c828b5f95f, pass after rebase)
- [x] nixosTests.installer.swraid
- [x] nixosTests.installer.zfsroot
- [x] nixosTests.networking.networkd.bond
- [x] nixosTests.networking.networkd.bridge
- [x] nixosTests.networking.networkd.dhcpOneIf
- [x] nixosTests.networking.networkd.dhcpSimple
- [x] nixosTests.networking.networkd.link
- [x] nixosTests.networking.networkd.loopback
- [x] nixosTests.networking.networkd.privacy
- [x] nixosTests.networking.networkd.routes
- [x] nixosTests.networking.networkd.sit
- [x] nixosTests.networking.networkd.static
- [x] nixosTests.networking.networkd.virtual
- [x] nixosTests.networking.networkd.vlan
- [x] nixosTests.networking.scripted.bond
- [x] nixosTests.networking.scripted.bridge
- [x] nixosTests.networking.scripted.dhcpOneIf
- [x] nixosTests.networking.scripted.dhcpSimple
- [x] nixosTests.networking.scripted.link
- [x] nixosTests.networking.scripted.loopback
- [x] nixosTests.networking.scripted.macvlan
- [x] nixosTests.networking.scripted.privacy
- [x] nixosTests.networking.scripted.routes
- [x] nixosTests.networking.scripted.sit
- [x] nixosTests.networking.scripted.static
- [x] nixosTests.networking.scripted.virtual
- [x] nixosTests.networking.scripted.vlan
