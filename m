From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next-23.05] Revert "cmake: 3.25.3 -> 3.26.4"
Date: Sat, 01 Jul 2023 11:06:38 +0000
Message-ID: <240892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240892
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#238508

There was no meaningful reason for this backport, and instead it
violated our policy on backportin breaking changes into our stable
release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/240892
base-commit: 115cbe461dc80d029b236e6d8d89086e43491aaf
