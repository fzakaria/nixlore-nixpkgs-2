From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma: Install Discover by default
Date: Wed, 30 Dec 2020 20:36:50 +0000
Message-ID: <107988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107988
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discover is a graphical software manager for Plasma. While it won't help users install software with Nix, it will help those users who want to install software with Snap and Flatpak. Upstream assumes it is installed by default (it is pinned to the task manager) so we should do that.

We can add a NixOS option `programs.plasma.discover.enable` which will default to `true` when the Plasma desktop is enabled. This will make sure any required services (e.g. Snap) are also enabled, but still allow the user to disable Discover if they do not use it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107988
