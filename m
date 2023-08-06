From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Sun, 06 Aug 2023 14:37:05 +0000
Message-ID: <247527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleans up `fetchzip` and `fetchurl` derivations a bit, improving Nixpkgs metrics.

`fetchzip` seems to change semantics with me removing arguments there, but it does not, since all that `pname` logic was ignored by underlying `fetchurl` anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247527
base-commit: 6e4f56287ae27866891299507fdb48c936d06f74
