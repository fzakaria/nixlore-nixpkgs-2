From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Skype for Linux: autostart doesn't work
Date: Sun, 05 Sep 2021 11:55:09 +0000
Message-ID: <136779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136779
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skype creates .desktop file with pre-hardcoded path to its binary in /usr/bin. /usr/bin is empty on NixOS and the path needs to be retrieved programmatically instead of being hardcoded.

https://answers.microsoft.com/en-us/skype/forum/sk_acc-sk_settings-sk_linux/skype-for-linux-autostart-doesnt-work-on-nixos/c800a127-49b4-4994-92ea-ab28a284141f

Most likely there is no sane way to fix that on Nix because the source code is not available, though I may be wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136779
