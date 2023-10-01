From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bootstrap-tools-cross: cleanup
Date: Sun, 01 Oct 2023 20:54:59 +0000
Message-ID: <258476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258476
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaning up the bootstrap to make automating the updating of the bootstrap files easier

- bootstrap-tools-cross: remove bootstrap files for systems which are not used in stdenv/linux/default.nix
- bootstrap-tools-cross: sort
- stdenv: remove unused loongson2f bootstrap files

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258476
base-commit: ba7d34357137e50a2c5f32b8f05b4c96c9bd4942
