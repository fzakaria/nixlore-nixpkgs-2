From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release.nix: don't block on aarch64-darwin boostrap tools
Date: Thu, 05 Jan 2023 18:29:28 +0000
Message-ID: <209193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They haven't worked for several months, so let's not start blocking now: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/stdenvBootstrapTools.aarch64-darwin.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209193
base-commit: d374964cb3d575ced4222b912ca9d03bd45d7e3d
