From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma: Don't symlink /share into the system environment
Date: Wed, 30 Dec 2020 20:41:09 +0000
Message-ID: <107989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107989
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling the Plasma desktop [symlinks `/share`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/plasma5.nix#L327) into the system environment. We should not symlink _anything_ in `/share` into the user environment, but instead use the NixOS module system more judiciously.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107989
