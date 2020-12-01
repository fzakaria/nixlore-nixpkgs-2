From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/installation-device: replace wpa_supplicant by iwd
Date: Tue, 01 Dec 2020 09:20:38 +0000
Message-ID: <105561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105561
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This a draft pr for https://github.com/NixOS/nixpkgs/issues/105560
~~Sill need to figure out how this interacts with other iso images, that build on top of `installation-device.nix`.~~
This will make all images, that do not build on top of `installation-cd-graphical-base` use `iwd`, since `installation-cd-graphical-base` is the only one referencing network-manager.

###### Things done

Built the minimal iso image with this and https://github.com/NixOS/nixpkgs/pull/105559 applied, closure size went down by 3M.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105561
base-commit: 2d2eed5fe2515c0842d40eba85366fdd60458cb1
