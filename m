From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add NixOS option to set PLASMA_USE_QT_SCALING
Date: Sat, 05 Dec 2020 03:01:51 +0000
Message-ID: <105943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105943
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add a NixOS option `services.xserver.desktopManagers.plasma5.useQtScaling` to set the `PLASMA_USE_QT_SCALING` environment variable. This variable is very useful for HiDPI displays, but it is not enabled by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105943
