From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[21.11] python3Packages.twisted: fix CVE-2022-21712"
Date: Wed, 06 Apr 2022 17:00:28 +0000
Message-ID: <167558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#166354

The patch doesn't get applied in the first place because of the overridden patchPhase on Linux, and the build fails everywhere else.

Will need to reinvestigate how to fix https://github.com/twisted/twisted/security/advisories/GHSA-92x2-jw7w-xvvx.

Fixes: #166912

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167558
base-commit: 941b4b8f048a383366e24c12022e99c87db09db6
