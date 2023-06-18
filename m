From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Sun, 18 Jun 2023 18:16:13 +0000
Message-ID: <238459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes #238412 (which contains the motivation).

I removed some mentions of that setting, because they set it to a lower value than 1048576.

Before merging: there are two mentions of `vm.max_map_count` I didn't remove, because they optionally set it in a script instead of using the NixOS option. It still is lower than 1048576, but they put a condition to not change it if the system one is higher. Should I remove these mentions too?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238459
base-commit: 7e38f9e981acb643ce705b9a74f8072be1724322
