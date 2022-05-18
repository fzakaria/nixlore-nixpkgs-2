From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] fix whitespace
Date: Wed, 18 May 2022 03:20:33 +0000
Message-ID: <173452.patch.c728f9c9a423@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/c728f9c9a4233efb8c1ef8af6ee6d9d3a602d219
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix whitespace
---
 pkgs/development/interpreters/clojure/nbb/deps.edn | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/deps.edn b/pkgs/development/interpreters/clojure/nbb/deps.edn
index ef32ab71d01c..a9e7aa9c3b7a 100644
--- a/pkgs/development/interpreters/clojure/nbb/deps.edn
+++ b/pkgs/development/interpreters/clojure/nbb/deps.edn
@@ -2,13 +2,13 @@
 {
  :deps {
         com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}
-        org.clojure/clojure              {:mvn/version "1.11.1"}        
+        org.clojure/clojure              {:mvn/version "1.11.1"}
         }
  :aliases {:nbb
            {:replace-deps
             {
              com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}
-             org.clojure/clojure              {:mvn/version "1.11.1"}        
+             org.clojure/clojure              {:mvn/version "1.11.1"}
              }
             }
            }
