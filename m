From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative user profile pictures
Date: Mon, 07 Mar 2022 00:35:00 +0000
Message-ID: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, user profile pictures as they are used in Gnome cannot be reasonably changed. The interface used for changing user icons in the Gnome system settings is unreliable (seems to only work for the preset icons). The only way to change them at all is to manually put them into `/var/lib/AccountsService/icons`.

My ideas to make declarative user icons possible are:
* Patch `accountsservice` to point the user icon dir to an immutable location in `/etc`
* systemd service to place user icons in `/var/lib/AccountsService/icons`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163080
