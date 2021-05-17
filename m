From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-c: Fix cargoSha256
Date: Mon, 17 May 2021 10:19:56 +0000
Message-ID: <123348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123348
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this failed to build on a machine without the main nix cache, so I noticed that this sha is stale.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123348
base-commit: 6569cadf665d5dd52460639ee9ef8ac143884f03
