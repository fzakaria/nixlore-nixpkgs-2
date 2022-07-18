From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluxcd: 0.31.3 -> 0.31.4
Date: Mon, 18 Jul 2022 12:41:47 +0000
Message-ID: <181947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181947
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fluxcd: 0.31.3 -> 0.31.4


Fixes
*    Fix SIGSEGV when resolving charts dependencies.
*    Fix Panic when no artifact in source.
*    decryptor: recover from SOPS store panic.
*    Fix spelling mistake in azure/exchanger.go.

Improvements
*    Retry downloading artifacts on not found errors.


Changelog: https://github.com/fluxcd/flux2/releases/tag/v0.31.4

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181947
base-commit: 8b72dae17b40c9461baeab2f174b86c582c82902
