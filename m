From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.rust-lang.rust-analyzer: 0.2.1048 -> 0.3.1059
Date: Wed, 18 May 2022 22:10:50 +0000
Message-ID: <173540.patch.63825f7496ca@nixpkgs.nixlore.dev>
In-Reply-To: <173540@nixpkgs.nixlore.dev>
References: <173540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173540/commits/63825f7496caa2f02e1650aec4e760c58c8abbe1
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update changes the extension's publisher from "matklad" to
"rust-lang" and moves it to `vscode-extensions.rust-lang.rust-analyzer`,
but keeps `vscode-extensions.matklad.rust-analyzer` for backwards
compatibility. It also bumps the version number from 0.2.xxx to 0.3.xxx,
as described in changelog #129.5:
https://rust-analyzer.github.io/thisweek/2022/05/17/changelog-129-5.html
---
 .../rust-analyzer/build-deps/package.json     |    5 +-
 .../extensions/rust-analyzer/default.nix      |    6 +-
 .../node-packages/node-packages.nix           | 5204 +++++++++--------
 3 files changed, 2648 insertions(+), 2567 deletions(-)

[nixlore: this patch is 583011 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vscode/extensions/rust-analyzer/build-deps/package.json b/pkgs/applications/editors/vscode/extensions/rust-analyzer/build-deps/package.json
diff --git a/pkgs/applications/editors/vscode/extensions/rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-analyzer/default.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/63825f7496caa2f02e1650aec4e760c58c8abbe1.patch
