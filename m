From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] doc/stdenv/meta: tests -> passthru.tests
Date: Tue, 20 Apr 2021 11:53:35 +0000
Message-ID: <119942.patch.2f21bc2fdb43@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942/commits/2f21bc2fdb4349ca89f3c8db9742cdaa15702a52
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the text understandable without knowing that these are identical.

Co-authored-by: Daniël de Kok <me@github.danieldk.eu>
---
 doc/stdenv/meta.chapter.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index 5f3e12ba0041..64924dceb717 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -178,6 +178,7 @@ NixOS tests run in a VM, so they are slower than regular package tests. For more
 Alternatively, you can specify other derivations as tests. You can make use of
 the optional parameter (here: `self`) to inject the correct package without
 relying on non-local definitions, even in the presence of `overrideAttrs`. This
+means `(mypkg.overrideAttrs f).passthru.tests` will be as expected, as long as the
 definition of `tests` does not rely on the original `mypkg` or overrides it in
 all places.
 
