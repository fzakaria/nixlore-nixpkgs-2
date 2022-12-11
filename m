From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-22.11] miniupnpc: use cmake for build"
Date: Sun, 11 Dec 2022 17:00:37 +0000
Message-ID: <205651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205651
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#202832

This pr introduced a regression in the stable channel as described in #204291.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205651
base-commit: dfef2e61107dc19c211ead99a5a61374ad8317f4
