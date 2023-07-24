From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/42] doc: Add empty development section
Date: Mon, 24 Jul 2023 21:20:02 +0000
Message-ID: <245243.patch.549ecbc977b1@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/549ecbc977b1d165f1de702f6c6fed0cdc1f5b6c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/development.md | 6 ++++++
 doc/manual.md.in   | 1 +
 2 files changed, 7 insertions(+)
 create mode 100644 doc/development.md

diff --git a/doc/development.md b/doc/development.md
new file mode 100644
index 000000000000..d1b479b6cd8a
--- /dev/null
+++ b/doc/development.md
@@ -0,0 +1,6 @@
+# Development of Nixpkgs {#part-development}
+
+This section shows you how Nixpkgs is being developed and how you can interact with the contributors and the latest updates.
+If you are interested in contributing yourself, see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
+
+<!-- In the future this section should also include: How to open issues (request backports, request updates, report bugs, ...), how to test pull requests, how to know if pull requests are available in channels, etc. -->
diff --git a/doc/manual.md.in b/doc/manual.md.in
index a4a73a913097..6b8d351380f9 100644
--- a/doc/manual.md.in
+++ b/doc/manual.md.in
@@ -10,5 +10,6 @@ using-nixpkgs.md
 lib.md
 stdenv.md
 builders.md
+development.md
 contributing.md
 ```
