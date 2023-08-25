From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.pillow & python3Packages.pillow-simd: Fix cross compilation"
Date: Fri, 25 Aug 2023 13:18:58 +0000
Message-ID: <251367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251367
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#249136

This PR caused over [13k rebuilds](https://gist.github.com/GrahamcOfBorg/fe7b707ecd078a881325b5583eb6f8b4) in total without justification for direct merge to master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251367
base-commit: 5f139d8cd67c3c432102d36dc71e876dd4035a09
