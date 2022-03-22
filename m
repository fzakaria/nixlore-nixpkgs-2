From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoResize and autoFormat should use mount options x-systemd.makefs and x-systemd.growfs instead of custom units
Date: Tue, 22 Mar 2022 10:56:16 +0000
Message-ID: <165256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165256
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd includes code in `systemd-fstab-generator` that will format and resize file systems automatically. There's no need for our custom units.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165256
