From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Sun, 06 Jun 2021 18:50:31 +0000
Message-ID: <125992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation

This PR implements a tighter control over the test environment. This reduces API surface leakage and possibly downstream "compatibility creap" (people using unintendedly accidentially exposed symbols).

##### Use Case

- Make future refactoring safer, while being small, incremental, safe and explicit all by itself. That's all it has.

---

- nixos/tests/test-driver: cleanup "dead" code (USE_SERIAL)
- nixos/tests/test-driver: cleanup nix expression
- nixos/tests/test-driver: normalise test driver entrypoint(s)
- nixos/tests/test-driver: better control test env symbols

(thi si an addition to https://github.com/NixOS/nixpkgs/pull/125979, only the last commit is relevant)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125992
base-commit: abeef13d12fbc2eecc75c1138bdcc0b9ad22b32d
