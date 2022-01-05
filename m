From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "linuxPackages: bump default 5.10 -> 5.15"
Date: Wed, 05 Jan 2022 00:30:51 +0000
Message-ID: <153531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#152505

Unfortunately, `linuxPackages_5_15.ena` is broken until upstream supports the kernel version. Since amazonImage was added as a constituent, it was causing evaluation failures for the constituent.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153531
base-commit: 6b1102d94bac18d5e8d3907e5f71abf9b1766cea
