From: "joconcepts" <joconcepts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clevis: Missing systemd units
Date: Mon, 28 Aug 2023 05:11:18 +0000
Message-ID: <251903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251903
X-GitHub-Login: joconcepts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Clevis package does not contain systemd units for askpass.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install clevis
2. try to use askpass via systemd

### Expected behavior
Usually askpass steps in to unlock luks crypted volumes. When these are crypted via clevis they will still as for password as the systemd units are missing.

### Additional context
Upstream units are already there: https://github.com/latchset/clevis/tree/master/src/luks/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251903
