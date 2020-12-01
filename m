From: "jamesluke" <jamesluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/manual: suggest wpa_supplicant command that doesn't fail with sudo
Date: Tue, 01 Dec 2020 00:41:29 +0000
Message-ID: <105521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105521
X-GitHub-Login: jamesluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install section of the manual currently suggests a command to get wpa_supplicant running, but it only works from a root shell. If one uses 'sudo' under a user shell, as is the first instinct of many users, one gets the error "/dev/fd/xx: No such file or directory". This new command works when run as root, user w/ sudo, and root w/ sudo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105521
base-commit: d495c4eb3b83aeecb70906bee3b41f23a13f76f7
