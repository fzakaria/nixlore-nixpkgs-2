From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding files in /etc/tmpfiles.d is now more difficult
Date: Mon, 31 Aug 2020 11:09:55 +0000
Message-ID: <96755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96755
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With #93073 merged overriding files in `/etc/tmpfiles.d` with e.g.: `"tmpfiles.d/tmp.conf".source = lib.mkForce (pkgs.writeTextFile ...` isn't possible anymore. See https://github.com/NixOS/nixpkgs/pull/93073#discussion_r468475818 for a discussion of this.

A workaround is to patch Nixpkgs but that isn't really desirable. I've decided to open this issue to make this easier to discover / search for and track the progress.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96755
