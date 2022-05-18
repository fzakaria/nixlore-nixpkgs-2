From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] Add files via upload
Date: Wed, 18 May 2022 03:20:35 +0000
Message-ID: <173452.patch.f7105ec3e3a9@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/f7105ec3e3a98fcff4d26f87a7d44d06eecf5c0f
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/clojure/nbb/deps.edn | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/development/interpreters/clojure/nbb/deps.edn

diff --git a/pkgs/development/interpreters/clojure/nbb/deps.edn b/pkgs/development/interpreters/clojure/nbb/deps.edn
new file mode 100644
index 000000000000..a9e7aa9c3b7a
--- /dev/null
+++ b/pkgs/development/interpreters/clojure/nbb/deps.edn
@@ -0,0 +1,15 @@
+
+{
+ :deps {
+        com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}
+        org.clojure/clojure              {:mvn/version "1.11.1"}
+        }
+ :aliases {:nbb
+           {:replace-deps
+            {
+             com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}
+             org.clojure/clojure              {:mvn/version "1.11.1"}
+             }
+            }
+           }
+ }
