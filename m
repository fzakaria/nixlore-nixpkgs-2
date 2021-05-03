From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell-updates: Example hackage-packages update
Date: Mon, 03 May 2021 21:11:39 +0000
Message-ID: <121624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121624
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a rather unorthodox PR as normally I would just push this to haskell-updates, but I thought it would be nice to briefly discuss this.

I have done:

1. Add `--do-commit` option to the relevant haskell update scripts.
2. Run: `maintainers/scripts/haskell/update-hackage.sh --do-commit && maintainers/scripts/haskell/update-stackage.sh --do-commit && maintainers/scripts/haskell/regenerate-hackage-packages.sh --do-commit`

@NixOS/haskell any suggestions for improvement?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121624
base-commit: 7a353215dc2bbae103dda03248bb6a2696dc5242
