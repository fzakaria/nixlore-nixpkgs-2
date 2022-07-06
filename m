From: "Farseen" <github@itsfarseen.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update doc/languages-frameworks/rust.section.md
Date: Wed, 06 Jul 2022 07:28:37 +0000
Message-ID: <180322.patch.aaca0aa11ede@nixpkgs.nixlore.dev>
In-Reply-To: <180322@nixpkgs.nixlore.dev>
References: <180322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180322/commits/aaca0aa11ede8e0360d7a93a53dbcf0fb0a46907
X-GitHub-Login: itsfarseen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 doc/languages-frameworks/rust.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 5168e8585002..31ba3f479a7b 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -213,7 +213,7 @@ rustPlatform.buildRustPackage rec {
 }
 ```
 
-### Cargo Workspaces {#workspaces}
+### Cargo Workspaces {#rust-cargo-workspaces}
 
 If your project uses cargo workspaces, and if you wish to compile only one of the crates in the workspace,
 use the `buildAndTestSubdir` option of `buildRustPackage`.
