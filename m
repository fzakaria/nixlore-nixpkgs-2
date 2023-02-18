From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "setup-hooks/reproducible-builds.sh: NIX_OUTPATH_USED_AS_RANDOM_SEED"
Date: Sat, 18 Feb 2023 10:32:01 +0000
Message-ID: <216935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216935
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#216016, because it is a stdenv rebuild and should have gone to staging

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216935
base-commit: ef56f34e07c157e5b9b694c0be2c8d2125239cb3
