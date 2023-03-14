From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos: add documentation stub for tests eval lib function
Date: Tue, 14 Mar 2023 03:48:49 +0000
Message-ID: <221109.patch.0b684a2d52de@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/0b684a2d52de579929f890ec897c05bace7889a2
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/lib-tests-eval.section.md | 1 +
 nixos/doc/manual/development/source-layout.chapter.md  | 1 +
 2 files changed, 2 insertions(+)
 create mode 100644 nixos/doc/manual/development/lib-tests-eval.section.md

diff --git a/nixos/doc/manual/development/lib-tests-eval.section.md b/nixos/doc/manual/development/lib-tests-eval.section.md
new file mode 100644
index 000000000000..8dd430ff9eec
--- /dev/null
+++ b/nixos/doc/manual/development/lib-tests-eval.section.md
@@ -0,0 +1 @@
+# Tests Evalutation {#sec-tests-evaluation}
diff --git a/nixos/doc/manual/development/source-layout.chapter.md b/nixos/doc/manual/development/source-layout.chapter.md
index 7a57c7880552..a1a1193f43f7 100644
--- a/nixos/doc/manual/development/source-layout.chapter.md
+++ b/nixos/doc/manual/development/source-layout.chapter.md
@@ -30,4 +30,5 @@ public interface of the library.
 
 ```{=include=} sections
 lib-modules-eval.section.md
+lib-tests-eval.section.md
 ```
