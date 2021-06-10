From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel rfkill interface changes in 5.11 requiring userspace fixes
Date: Thu, 10 Jun 2021 14:13:44 +0000
Message-ID: <126486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported on https://mail.gnome.org/archives/distributor-list/2021-June/msg00000.html we need some patches:

In particular:

 * gnome-settings-daemon needs https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/232
 * bluetoothd needs https://patchwork.kernel.org/project/bluetooth/patch/20210503131210.90066-1-benjamin@sipsolutions.net/

cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126486
