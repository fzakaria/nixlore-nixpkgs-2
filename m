From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "zlib: add patch for CVE-2022-37434"
Date: Sun, 07 Aug 2022 23:52:00 +0000
Message-ID: <185613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185613
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#185554

It looks like this causes curl's tests to fail on linux with a crash. See #185578 for more discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185613
base-commit: 6f30d456e055217058ee6ea72fddbd9148a11e43
