From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netatalk: FreeBSD patchset 3.1.13_3, critical fix
Date: Thu, 20 Oct 2022 14:17:02 +0000
Message-ID: <196933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196933
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for https://github.com/NixOS/nixpkgs/issues/189510 , supersedes stale https://github.com/jcumming/nixpkgs/commit/fc3c859f802808b7fe71978f86d89be4c29ae46f

Essentially that's the same code, just the hashes are fixed. I've tested it locally, it works as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196933
base-commit: fc6c16991e7e4f507706eeda5dbf7135c2e6bcd6
