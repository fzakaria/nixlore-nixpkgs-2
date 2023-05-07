From: "cloudlena" <cloudlena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Hyprland to GnuPG configuration for default Pinentry flavor
Date: Sun, 07 May 2023 21:37:10 +0000
Message-ID: <230578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230578
X-GitHub-Login: cloudlena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds [Hyprland](https://hyprland.org/) as a potential condition for enabling `gnome3` as the GnuPG Pinentry flavor by default. Without this, users of Hyprland will be defaulted to the `ncurses` flavor, which will not work outside the terminal.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230578
base-commit: 3207005942b872f6e7fc34caa9c20c98b511feb1
