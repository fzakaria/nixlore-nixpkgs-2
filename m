From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu: black screen after resume from suspend
Date: Tue, 26 Apr 2022 14:21:23 +0000
Message-ID: <170429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170429
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

i was able to connect via ssh to get the dmesg... now not even htop starts. the kernel seem to have problems

dmesg: https://gist.github.com/davidak/a98e70b4de9d20af153177a6867038d3

issue happened at 16:00, i resumed and suspended successfully before

### Steps To Reproduce
Steps to reproduce the behavior:
1. suspend
2. resume
3. login
4. black screen

### Expected behavior
usable computer

### Screenshots
imagine a complete black image

### Additional context
it seem that the problem might be caused by too many chrome tabs

maybe related to https://github.com/NixOS/nixpkgs/issues/119843

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre369988.1ffba9f2f68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"home-manager-21.11, nixos-22.05pre369988.1ffba9f2f68, nixos-hardware, nixos-unstable-22.05pre369988.1ffba9f2f68"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Hardware:

Intel Core i9 9900K
AMD Radeon RX 6600 XT
Gigabyte Z390 UD Mainboard

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170429
