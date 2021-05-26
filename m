From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unstable: unable to boot since 2021-05-14
Date: Wed, 26 May 2021 12:54:04 +0000
Message-ID: <124489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124489
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am unable to boot into a new configuration including 2021-05-18. The last one that boots is 2021-05-14.
usb mouse and keyboard are not found and it never prompts for my luks password.

**To Reproduce**
Steps to reproduce the behavior:
1. sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos
2. sudo nixos-rebuild switch --upgrade

**Screenshots**
![IMG_20210526_144238](https://user-images.githubusercontent.com/5040694/119662562-d15add00-be31-11eb-96c0-bd3b6ce94723.jpg)

**Additional context**
I am not aware that I changed something in my configuration.nix since 2021-05-14.

HW: Lenovo ThinkPad X1 Yoga (4th Gen)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.35, NixOS, 21.05pre289039.d1601a40c48 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.11pre291991.ea7d4aa9b82"`
 - channels(me): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124489
