From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for zfs's mount generator
Date: Wed, 03 Jun 2020 10:07:18 +0000
Message-ID: <89396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since zfs 0.8.4 we have proper systemd support for zfs datasets.

https://github.com/openzfs/zfs/commit/55d80e651a8c19919b8ee6a1c05fb36ad97ab5ad

This can be used to mount zfs datasets with zfs's native mount without relying on legacy mounts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89396
