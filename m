From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Minor fixes for `emptyValue`s
Date: Thu, 17 Feb 2022 17:02:58 +0000
Message-ID: <160487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160487
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Split off from https://github.com/NixOS/nixpkgs/pull/132448 since it's mostly separate change.

This fixes two `emptyValue` values and adds some test cases for `emptyValue`s.

Originally I also wanted to use these `emptyValue`'s as defaults when no `default` is specified for an option, but I think that might not be a great idea.

###### Things done

- [x] Wrote and ran lib tests successfully with `lib/tests/modules.sh`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160487
base-commit: ea517b2af5dccac285b6633425f45f18bf53976a
