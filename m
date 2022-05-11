From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is it time to remove flatbuffers 1.12?
Date: Wed, 11 May 2022 19:14:36 +0000
Message-ID: <172596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172596
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We define two [flatbuffers](https://github.com/google/flatbuffers) packages, one for version 1.12 and one for version 2.0. The package for version 1.12 [no longer builds on Hydra with clang](https://hydra.nixos.org/build/176096751).

Upstream has the fixes needed but only for version 2.0. The version 1.12 branch does not appear maintained, and there [have not been any commits](https://github.com/google/flatbuffers/commits/v1.12.1) to it since March of 2020.

We can continue to maintain this (e.g. we can disable warnings, or we can adapt those fixes to 1.12 and patch them), but perhaps we could drop support for the old version altogether?

ZHF: #172160

/cc @teh @cpcloud

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172596
