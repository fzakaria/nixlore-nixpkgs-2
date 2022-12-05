From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update doc/contributing/coding-conventions.chapter.md
Date: Mon, 05 Dec 2022 11:08:17 +0000
Message-ID: <204626.patch.d9f9ead58a39@nixpkgs.nixlore.dev>
In-Reply-To: <204626@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626/commits/d9f9ead58a390545e9b508cbfb71e56cd5824199
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mostly Void <dit7ya@users.noreply.github.com>
---
 doc/contributing/coding-conventions.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index a8cea4493cc2..275a3c7af5d2 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -674,7 +674,7 @@ stdenv.mkDerivation {
 ### Import From Derivation {#ssec-import-from-derivation}
 
 Import From Derivation (IFD) is disallowed in Nixpkgs for performance reasons:
-[Hydra] evaluates the entire package set, and sequential builds during evalation would increase evaluation times to become impractical.
+[Hydra] evaluates the entire package set, and sequential builds during evaluation would increase evaluation times to become impractical.
 
 [Hydra]: https://github.com/NixOS/hydra
 
