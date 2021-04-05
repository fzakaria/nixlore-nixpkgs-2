From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.03 -> 17.04
Date: Mon, 05 Apr 2021 04:45:48 +0000
Message-ID: <118532.c813178864@nixpkgs.nixlore.dev>
In-Reply-To: <118532@nixpkgs.nixlore.dev>
References: <118532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118532#issuecomment-813178864
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118532` at 2c58740b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- libsForQt512.ark
- multibootusb
- spring
- springLobby
- unetbootin

  4 packages failed to build:

- sweethome3d.furniture-editor <https://gist.github.com/e012fc524eedcdbc9da7cb938debe7a2>
- sweethome3d.textures-editor <https://gist.github.com/4d916013da37178f326a979d15dd488f>
- win-spice <https://gist.github.com/35dff849c079f0f141d5c9d01a32aa97>
- zdoom <https://gist.github.com/3877ec355f619d33efd5712920a61e60>

  25 packages built successfully:

- dtrx
- far2l
- fuse-7z-ng
- hostsblock
- kcc
- libsForQt5.ark (libsForQt515.ark ,plasma5Packages.ark)
- libsForQt514.ark
- mcomix3
- p7zip
- patool (python38Packages.patool)
- portmod
- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full
- python39Packages.patool
- r2mod_cli
- rarcrack
- sabnzbd
- sweethome3d.application
- win-qemu
- win-signed-gplpv-drivers
- win-virtio
- woeusb
- xarchiver

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/archivers/p7zip/default.nix:1:28:
```
  |
1 | { stdenv, fetchFromGitHub, fetchpatch, lib, enableUnfree ? false }:
  |                            ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118532` at 2c58740b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libsForQt512.ark
- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_latest.prl-tools
- multibootusb
- spring
- springLobby

  9 packages failed to build:

- linuxPackages_4_14.prl-tools <https://gist.github.com/6c37a71758610793c815cbb0cb2fb334>
- linuxPackages_4_4.prl-tools <https://gist.github.com/8983eb0563850b2246ac49fa546eaca8>
- linuxPackages_4_9.prl-tools <https://gist.github.com/a97ff24b8f0fe344a820273ab63d7f5c>
- lutris <https://gist.github.com/dbf1e8a60c40e54042cdd61758fd17d2>
- lutris-free <https://gist.github.com/804aae734800e0d2e7f08c8ea1821174>
- protontricks <https://gist.github.com/60b82c492f70433c5c6da84cfe9a098c>
- sweethome3d.furniture-editor <https://gist.github.com/097dd1070ee8897ca3dca959d44ef9d2>
- sweethome3d.textures-editor <https://gist.github.com/d8fef227c67bca1c66ebd29d4585ea32>
- win-spice <https://gist.github.com/9bbfe21c73def76917dec7967793d99b>

  2 packages skipped due to time constraints:

- playonlinux
- winetricks

  42 packages built successfully:

- dtrx
- far2l
- fuse-7z-ng
- hostsblock
- kcc
- libsForQt5.ark (libsForQt515.ark ,plasma5Packages.ark)
- libsForQt514.ark
- lightburn
- linuxPackages-libre.ply
- linuxPackages.ply (linuxPackages_5_10.ply ,linuxPackages_hardened.ply ,linuxPackages_xen_dom0.ply ,linuxPackages_xen_dom0_hardened.ply)
- linuxPackages_4_14.ply
- linuxPackages_4_19.ply
- linuxPackages_4_4.ply
- linuxPackages_4_9.ply
- linuxPackages_5_11.ply (linuxPackages_latest.ply ,linuxPackages_latest_hardened.ply ,linuxPackages_latest_xen_dom0.ply ,linuxPackages_latest_xen_dom0_hardened.ply)
- linuxPackages_5_4.ply
- linuxPackages_hardkernel_4_14.ply (linuxPackages_hardkernel_latest.ply)
- linuxPackages_latest-libre.ply
- linuxPackages_lqx.ply
- linuxPackages_testing_bcachefs.ply
- linuxPackages_zen.ply
- lutris-unwrapped
- mcomix3
- p7zip
- patool (python38Packages.patool)
- portmod
- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full
- python39Packages.patool
- r2mod_cli
- rarcrack
- sabnzbd
- sweethome3d.application
- unetbootin
- win-qemu
- win-signed-gplpv-drivers
- win-virtio
- woeusb
- xarchiver
- zdoom

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/archivers/p7zip/default.nix:1:28:
```
  |
1 | { stdenv, fetchFromGitHub, fetchpatch, lib, enableUnfree ? false }:
  |                            ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
