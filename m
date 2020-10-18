From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert "linuxPackages.nvidia_x11.persistenced: fix build"
Date: Sun, 18 Oct 2020 18:32:49 +0000
Message-ID: <101017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101017
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#100991

Although it fixed the build, the program just crashes at runtime now.

Probably better to just update from upstream and hope that they have fixed the issue

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101017
base-commit: 2e67196d79fe0422fa5f4e519c7309e2103f029c
