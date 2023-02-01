From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.lists.ifilter0: init
Date: Wed, 01 Feb 2023 17:34:33 +0000
Message-ID: <214021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Originally part of https://github.com/NixOS/nixpkgs/pull/119286, credit for the smart O(n) implementation goes to @bb010g! I only rebased, improved readability and added comments and tests.

###### Things done

- [x] Wrote and ran tests successfully (`nix-instantiate --eval --strict lib/tests/misc.nix`)
- [x] Has documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214021
base-commit: f98e5d632f974c6c966c0eb10a5ddbf067643498
