From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: skip EFI update to 252.1
Date: Tue, 27 Dec 2022 22:26:51 +0000
Message-ID: <208033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208033
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That version has a regression that leaves some machines unbootable. While we wait for the fix to land in master, this is a workaround that should save people some pain.

See https://github.com/NixOS/nixpkgs/pull/205946#issuecomment-1366083167

This can be immediately reverted in `staging` (or `staging-next`) since the systemd update is already there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208033
base-commit: 14a61e74bec8454430dc9d707caf16225c0318bf
