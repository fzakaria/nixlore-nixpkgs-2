From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client segfaults at startup
Date: Sat, 29 Oct 2022 21:16:43 +0000
Message-ID: <198535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198535
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since 2868077cdc900cc66ea642e3f088edefe765579b (on nixos-22.05), nextcloud-client segfaults at startup. (I bisected it.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git checkout 2868077cdc900cc66ea642e3f088edefe765579b`
2. `nix-build -A nextcloud-client && ./result/bin/nextcloud`
3. Watch it fail to start with a segfault.

### Expected behavior
Application starts, no segfault.

### Metadata
NixOS 22.05

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198535
