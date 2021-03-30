From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildCrystalPackage doesn't handle transitive dependencies
Date: Tue, 30 Mar 2021 07:08:42 +0000
Message-ID: <118017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118017
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scry 0.9.0 depends on lsp which in turn depends on `json_mapping` which although already pulled in as part of `scry` isn't made available to `lsp` thus causing the build to fail.

Cc: @NixOS/crystal-lang

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118017
