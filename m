From: "Nicolas Lenz" <nicolas@eisfunke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add section about mkShellNoCC
Date: Sat, 07 Oct 2023 11:26:54 +0000
Message-ID: <259567.patch.8c65bdc33426@nixpkgs.nixlore.dev>
In-Reply-To: <259567@nixpkgs.nixlore.dev>
References: <259567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259567/commits/8c65bdc334264c53cf1b8853d17c8817b304d594
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/special/mkshell.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/build-helpers/special/mkshell.section.md b/doc/build-helpers/special/mkshell.section.md
index 96d43535955f..e39bef7468e3 100644
--- a/doc/build-helpers/special/mkshell.section.md
+++ b/doc/build-helpers/special/mkshell.section.md
@@ -29,6 +29,10 @@ pkgs.mkShell {
 
 ... all the attributes of `stdenv.mkDerivation`.
 
+## Variants {#sec-pkgs-mkShell-variants}
+
+`pkgs.mkShellNoCC` is a variant that uses `stdenvNoCC` instead of `stdenv` as base environment. This is useful if no C compiler is needed in the shell environment.
+
 ## Building the shell {#sec-pkgs-mkShell-building}
 
 This derivation output will contain a text file that contains a reference to
