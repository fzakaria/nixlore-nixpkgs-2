From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.hyperv-daemons: add path conditions for kvp and vss
Date: Sun, 04 Dec 2022 13:44:03 +0000
Message-ID: <204480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204480
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same spirit as https://github.com/NixOS/nixpkgs/pull/120835

I ran into this because Vultr's virtualisation is now detected as HyperV instead of QEMU, but `/dev/vmbus` doesn't exist so this service failed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204480
base-commit: fff98427fb55dfa2410445c77c6f055e3825495d
