From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] electron apps: fix wayland window decorations
Date: Fri, 23 Sep 2022 19:24:50 +0000
Message-ID: <192659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192659
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `NIXOS_OZONE_WL=1` on a gnome wayland session results in missing window decorations.

The arguments recommended on ArchLinux fixes the issue: https://wiki.archlinux.org/title/Wayland#Electron

This PR only patches vscode but maybe it would make sense to apply this patch to all other pkgs using `NIXOS_OZONE_WL`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192659
base-commit: 854fdc68881791812eddd33b2fed94b954979a8e
