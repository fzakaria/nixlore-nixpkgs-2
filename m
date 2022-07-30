From: "munyari" <munyari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Login screen blanks out on fresh install - Framework Intel 12 Gen
Date: Sat, 30 Jul 2022 11:46:58 +0000
Message-ID: <183955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183955
X-GitHub-Login: munyari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have a new Framework laptop. I ran the graphical installer of a Live USB to install Nix 22.05 with Gnome, and that ran to completion just fine. After installation and rebooting, I see the login prompt for a few seconds, but this disappears and the whole screen blanks out, leaving a blinking cursor in the top right. 


### Steps to reproduce
1. Make a USB live image with NixOS 22.05
2. Insert and install on Framework Laptop with Intel 12th Gen
3. Reboot


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183955
