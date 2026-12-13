From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] eslint: 10.15.0 -> 10.17.0 (#601594)
Date: Sun, 13 Dec 2026 07:39:35 +0000
Message-ID: <601727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601727
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213073935.Nspi4FeiiDHBV01uV-f2Xs429iCrpA7lo4ey4GbHLPM@z>

Backport of #601594 to `release-26.11` (eslint 10.15.0 -> 10.17.0).

Cherry-pick of 831e863 conflicts in `package.nix`/`package-lock.json`; resolved using the 10.17.0 files from that commit.

Built `eslint` on x86_64-linux; `eslint --version` -> v10.17.0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601727
base-commit: 40b095a7ab30a5591ca366380464ce81335d14d5
