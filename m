From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 4: leftovers
Date: Fri, 11 Aug 2023 13:22:00 +0000
Message-ID: <248528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248528
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continues where #245388 and #247977 left off.

This replaces all the leftover references to `fetchzip`'s "source" in `sourceRoot` package attribute with `src.name` and similar.

A noop, build-wise.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248528
base-commit: c1afd64a4c4203d38fdc3252afe9e608487c5d8c
