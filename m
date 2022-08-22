From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update doc/languages-frameworks/rust.section.md
Date: Mon, 22 Aug 2022 21:30:22 +0000
Message-ID: <187919.patch.471676851335@nixpkgs.nixlore.dev>
In-Reply-To: <187919@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919/commits/4716768513350cd9a7f4b93daf100285e16a5348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 doc/languages-frameworks/rust.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 1073a97888ea..2b4b01718d70 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -648,7 +648,7 @@ buildPythonPackage rec {
 
 When run, `cargo build` produces a file called `Cargo.lock`,
 containing pinned versions of all dependencies. Nixpkgs contains a
-tool called `carnix` (`nix-env -iA nixos.carnix`), which can be used
+tool called `crate2Nix` (`nix-shell -p crate2nix`), which can be used
 to turn a `Cargo.lock` into a Nix expression.
 
 That Nix expression calls `rustc` directly (hence bypassing Cargo),
