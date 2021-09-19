From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firejail: Remove symlink check patch
Date: Sun, 19 Sep 2021 09:57:40 +0000
Message-ID: <138514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138514
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes an issue using Firejail on NixOS mentioned here https://github.com/netblue30/firejail/issues/2758#issuecomment-805174951
Even one specifies a custom hosts file with command line argument `--hosts-file`, firejail is still checking if `/etc/hosts` is a symlink and fails. This patch removes the check which is not needed on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138514
base-commit: 5a4d8e54c3b252700e85774c8189f078447876bb
