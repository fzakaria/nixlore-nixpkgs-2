From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PrivateUserOwnership should be PrivateUsersOwnership in the systemd-nspawn module
Date: Wed, 31 Aug 2022 00:38:51 +0000
Message-ID: <189046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189046
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to [man pages](https://man.archlinux.org/man/systemd.nspawn.5#%5BFILES%5D_SECTION_OPTIONS), the name is `PrivateUsersOwnership`, not `PrivateUserOwnership`

The file in question:

https://github.com/NixOS/nixpkgs/blob/a63021a330d8d33d862a8e29924b42d73037dd37/nixos/modules/system/boot/systemd/nspawn.nix#L30

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189046
