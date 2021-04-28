From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] do not mention trivial builders
Date: Wed, 28 Apr 2021 12:10:22 +0000
Message-ID: <121015.patch.c3ea8c4dd909@nixpkgs.nixlore.dev>
In-Reply-To: <121015@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015/commits/c3ea8c4dd909d081ff6aae007f1872b367dacc14
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index dbe0a589e4a4..7ca9ee3ff76d 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -987,7 +987,7 @@ Interpreter paths that point to a valid Nix store location are not changed.
 
 ::: note
 A script file must be marked as executable, otherwise it will not be
-considered. [Trivial Builders](#chap-trivial-builders) do this automatically where appropriate.
+considered.
 :::
 
 This mechanism ensures that the interpreter for a given script is always found and is exactly the one specified by the build.
