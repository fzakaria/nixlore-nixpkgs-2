From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Sun, 13 Jun 2021 18:54:46 +0000
Message-ID: <126777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nowadays most applications require a good amount of inotify watches,
so raise our default to what other distros do. If kernel supports it
enable dynamic setting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126777
base-commit: 9cc60287dc90de22a9da583f59fef64ca5db65f1
