From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Mon, 21 Aug 2023 20:45:49 +0000
Message-ID: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent changes to `cargo-auditable-cargo-wrapper` and `librsvg`    caused it to ignore the user's decision to opt out of `cargo-audit`    functionality, partially because `librsvg` does not use    `buildRustPackage`.

This commit restores the single-point-of-opt-out from this mis-named    functionality: `cargo-audit.meta.broken`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250615
base-commit: b34fcf1afbb7003770d970f13db1e8b53af3416f
