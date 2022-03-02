From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "buildDotnetModule: enable RestoreUseStaticGraphEvaluation"
Date: Wed, 02 Mar 2022 10:16:38 +0000
Message-ID: <162476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162476
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0b1856bfe3837b4509b180b4e9e51d19a88231ba.

This broke one of our clients projects where a local libary could no
longer be found. Since there is no easy way to disable it's better
if this flag is set per project using `dotnetRestoreFlags`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162476
base-commit: 28e52fe4960f5ead65cd9c4e2b032e2511a59afe
