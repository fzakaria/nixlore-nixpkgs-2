From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luks initrd module segfaults with yubikey
Date: Wed, 09 Nov 2022 16:20:25 +0000
Message-ID: <200405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200405
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At boot I get the prompt `Enter two-factor passphrase:` and can enter any password. After pressing enter I get a segmentation fault from BusyBox with formatting information about printf.

### Steps To Reproduce
0. set up an luks encrypted volume with yubikey passphrase following the [wiki](https://nixos.wiki/wiki/Yubikey_based_Full_Disk_Encryption_(FDE)_on_NixOS)
1. boot into the configuration
2. enter any characters and press enter

### Expected behavior
The luks volume is opened and boot continues.

### Screenshots
![20221109_165507](https://user-images.githubusercontent.com/94846592/200881575-93c7c5d2-5644-4052-ac4d-4385ef85d807.jpg)

### Additional context
my nixos config:


### Notify maintainers
@vcunat 
@ctem
@oxij 

### Metadata
I can't boot into the system but I am running on the newest nixos-unstable release at the time.
[my configuration.nix](https://pastebin.pl/view/68282667)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200405
