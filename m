From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logrotate: fix config check without sandbox
Date: Fri, 08 Jul 2022 22:15:19 +0000
Message-ID: <180778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180778
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make logrotate not try to write to /var/lib/logrotate.status by
using an alternate path.
(also can't use /tmp)

Fixes #180734

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180778
base-commit: 0cc5f8b47cd6fd84ca3cd22b1b3c63c801dcb312
