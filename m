From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Partially_revert_"haskellPackages.mkDerivation:_pro?= =?utf-8?q?pagate_pc_deps_for=E2=80=A6?=
Date: Fri, 13 Oct 2023 15:36:00 +0000
Message-ID: <260907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260907
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… GHC >= 9.4"

This reverts commit a83158c7b9c248032de5be0e69a38c5c44f00801.

The commit  a83158c7b9c248032de5be0e69a38c5c44f00801 is responsible for this build failure:

https://hydra.nixos.org/build/230564652

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260907
base-commit: 8a83d296d759470dc4eca93ddb4e4a6151125dc8
