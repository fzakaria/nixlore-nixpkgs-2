From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calamares Installer: Network setup and keyboard layout
Date: Mon, 09 May 2022 06:07:39 +0000
Message-ID: <172134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172134
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Booted from USB stick containing `nixos-gnome-22.05pre375061.c777cdf5c56-x86_64-linux.iso`.  Eventually Calamares installer came up, but it complained about there not being a network connection.  The NixOS manual indicates to setup a network connection using `nmtui`, but Calamares was already complaining before I could do so.  Had to configure the network then restart Calamares before it would notice, so why bother starting it up automatically in the first place unless it has a network setup step built into it?

I also noticed in the step where you configure keyboard layout, the chosen layout isn't actually used by the running Calamares instance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172134
