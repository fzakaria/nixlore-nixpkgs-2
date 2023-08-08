From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate, part 3
Date: Tue, 08 Aug 2023 17:47:19 +0000
Message-ID: <247977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continues where #245388 left off.

This replaces many static source paths in derivation's  `sourceRoot` and related attributes with references to `src.name` and similar.

It's a noop build-wise except for the last commit which only rebuilds `keeperrl` (I couldn't help myself there).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247977
base-commit: 697d536087725659f0e047918b57082dcc5e258a
