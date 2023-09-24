From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update vim-plugin-names: lsp-zero.vim uses the HEAD branch, not main
Date: Sun, 24 Sep 2023 23:25:15 +0000
Message-ID: <257155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257155
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lsp-zero.vim`'s code is currently outdated even thought its version in nix is "2023-08-23".
This is because upstream points to the current version with `HEAD` instead of `main`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257155
base-commit: 7a862f0a660d5bd850457a0ad7772e1672109ccd
