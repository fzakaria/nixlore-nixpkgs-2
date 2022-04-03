From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cross-compilation.chapter.md: give examples of all depFooBar cases
Date: Sun, 03 Apr 2022 02:36:17 +0000
Message-ID: <166991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166991
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit describes the "->" notation for dependency types in
greater detail, and uses g++ to provide examples of all six cases
(although the host->target and target->target examples are a bit
artificial).

It also adds three more rows to the table for the "->\*" dependency
types for non-compiler-like packages; these dependency types were
already present in the documentation but the "\*" was not really
explained.

Lastly, this commit adds a hyperlink to the table from the place where
it is mentioned in the "specifying dependencies" chapter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166991
base-commit: 21299f3dd3ff475f19bc8933f30ebb6a135799f1
