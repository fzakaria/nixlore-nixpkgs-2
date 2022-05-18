From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] Delete deps.edn
Date: Wed, 18 May 2022 03:20:34 +0000
Message-ID: <173452.patch.38976122f1c8@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/38976122f1c8876c9bc6ac19cd472dd2b09f4b52
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/clojure/nbb/deps.edn | 15 ---------------
 1 file changed, 15 deletions(-)
 delete mode 100644 pkgs/development/interpreters/clojure/nbb/deps.edn

diff --git a/pkgs/development/interpreters/clojure/nbb/deps.edn b/pkgs/development/interpreters/clojure/nbb/deps.edn
deleted file mode 100644
index a9e7aa9c3b7a..000000000000
--- a/pkgs/development/interpreters/clojure/nbb/deps.edn
+++ /dev/null
@@ -1,15 +0,0 @@
-
-{
- :deps {
-        com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}
-        org.clojure/clojure              {:mvn/version "1.11.1"}
-        }
- :aliases {:nbb
-           {:replace-deps
-            {
-             com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}
-             org.clojure/clojure              {:mvn/version "1.11.1"}
-             }
-            }
-           }
- }
